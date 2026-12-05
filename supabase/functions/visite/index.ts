// Enregistre une page vue du glossaire (adresse IP lue côté serveur, géolocalisation mise en cache par IP)
import { createClient } from "npm:@supabase/supabase-js@2";
const CORS = { "Access-Control-Allow-Origin": "*", "Access-Control-Allow-Headers": "content-type, apikey, authorization", "Access-Control-Allow-Methods": "POST, OPTIONS" };
const db = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!);
const ROBOT = /bot|crawl|spider|slurp|bingpreview|facebookexternalhit|headless|lighthouse|google-inspectiontool|python|curl|wget|axios|node-fetch/i;
const coupe = (s: unknown, n: number) => (typeof s === "string" ? s.slice(0, n) : null);

async function geolocaliser(ip: string): Promise<Record<string, string | null> | null> {
  const essais: [string, (g: any) => Record<string, string | null> | null][] = [
    [`https://ipwho.is/${ip}?lang=fr`, g => g?.success ? { pays: g.country, code_pays: g.country_code, region: g.region, ville: g.city, organisation: g.connection?.org || g.connection?.isp || null } : null],
    [`https://ipapi.co/${ip}/json/`, g => g && !g.error && g.country_name ? { pays: g.country_name, code_pays: g.country_code, region: g.region, ville: g.city, organisation: g.org || null } : null],
    [`http://ip-api.com/json/${ip}?lang=fr&fields=status,country,countryCode,regionName,city,isp,org`, g => g?.status === "success" ? { pays: g.country, code_pays: g.countryCode, region: g.regionName, ville: g.city, organisation: g.org || g.isp || null } : null],
    [`https://get.geojs.io/v1/ip/geo/${ip}.json`, g => g?.country ? { pays: g.country, code_pays: g.country_code, region: g.region || null, ville: g.city || null, organisation: g.organization_name || null } : null],
  ];
  for (const [url, lire] of essais) {
    try {
      const r = await fetch(url, { signal: AbortSignal.timeout(2500), headers: { "User-Agent": "glossaire-stc/1.0" } });
      const g = lire(await r.json());
      if (g) return g;
      console.log("geo vide", url.split("/")[2], r.status);
    } catch (e) { console.log("geo erreur", url.split("/")[2], String(e)); }
  }
  return null;
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: CORS });
  if (req.method !== "POST") return new Response("", { status: 405, headers: CORS });
  try {
    const b = await req.json().catch(() => ({}));
    const ip = (req.headers.get("cf-connecting-ip") || req.headers.get("x-forwarded-for") || "").split(",")[0].trim() || null;
    const ua = req.headers.get("user-agent") || "";
    let geo: Record<string, string | null> = { pays: null, code_pays: null, region: null, ville: null, organisation: null };
    if (ip) {
      const { data: prev } = await db.from("visite").select("pays,code_pays,region,ville,organisation").eq("ip", ip).not("pays", "is", null)
        .gte("ts", new Date(Date.now() - 30 * 864e5).toISOString()).order("ts", { ascending: false }).limit(1);
      if (prev && prev.length) geo = prev[0];
      else {
        geo = await geolocaliser(ip) ?? geo;
      }
    }
    await db.from("visite").insert({
      ip, ...geo,
      chemin: coupe(b.chemin, 400), referent: coupe(b.referent, 400), user_agent: coupe(ua, 400),
      langue: coupe(b.langue, 20), ecran: coupe(b.ecran, 20), visiteur: coupe(b.visiteur, 64), session: coupe(b.session, 64),
      est_robot: ROBOT.test(ua),
    });
    return new Response(JSON.stringify({ ok: true }), { headers: { ...CORS, "Content-Type": "application/json" } });
  } catch (e) {
    return new Response(JSON.stringify({ ok: false }), { status: 200, headers: { ...CORS, "Content-Type": "application/json" } });
  }
});
