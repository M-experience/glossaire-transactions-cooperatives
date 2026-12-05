// Enregistre une page vue du glossaire (adresse IP lue côté serveur, géolocalisation mise en cache par IP)
import { createClient } from "npm:@supabase/supabase-js@2";
const CORS = { "Access-Control-Allow-Origin": "*", "Access-Control-Allow-Headers": "content-type, apikey, authorization", "Access-Control-Allow-Methods": "POST, OPTIONS" };
const db = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!);
const ROBOT = /bot|crawl|spider|slurp|bingpreview|facebookexternalhit|headless|lighthouse|google-inspectiontool|python|curl|wget|axios|node-fetch/i;
const coupe = (s: unknown, n: number) => (typeof s === "string" ? s.slice(0, n) : null);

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
        try {
          const r = await fetch(`https://ipwho.is/${encodeURIComponent(ip)}?lang=fr`, { signal: AbortSignal.timeout(2500) });
          const g = await r.json();
          if (g && g.success) geo = { pays: g.country ?? null, code_pays: g.country_code ?? null, region: g.region ?? null, ville: g.city ?? null, organisation: g.connection?.org || g.connection?.isp || null };
        } catch (_) { /* géolocalisation facultative */ }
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
