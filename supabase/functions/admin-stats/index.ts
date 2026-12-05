// Accès protégé par mot de passe aux statistiques de fréquentation du glossaire
import { createClient } from "npm:@supabase/supabase-js@2";
const CORS = { "Access-Control-Allow-Origin": "*", "Access-Control-Allow-Headers": "content-type, apikey, authorization", "Access-Control-Allow-Methods": "POST, OPTIONS" };
const db = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!);
const enc = new TextEncoder();
const hex = (b: ArrayBuffer) => [...new Uint8Array(b)].map(x => x.toString(16).padStart(2, "0")).join("");
const alea = (n: number) => hex(crypto.getRandomValues(new Uint8Array(n)).buffer);
const rep = (o: unknown, s = 200) => new Response(JSON.stringify(o), { status: s, headers: { ...CORS, "Content-Type": "application/json" } });

async function pbkdf2(mdp: string, sel: string) {
  const k = await crypto.subtle.importKey("raw", enc.encode(mdp), "PBKDF2", false, ["deriveBits"]);
  return hex(await crypto.subtle.deriveBits({ name: "PBKDF2", salt: enc.encode(sel), iterations: 210000, hash: "SHA-256" }, k, 256));
}
async function hmac(cle: string, msg: string) {
  const k = await crypto.subtle.importKey("raw", enc.encode(cle), { name: "HMAC", hash: "SHA-256" }, false, ["sign"]);
  return hex(await crypto.subtle.sign("HMAC", k, enc.encode(msg)));
}
const egal = (a: string, b: string) => { if (a.length !== b.length) return false; let d = 0; for (let i = 0; i < a.length; i++) d |= a.charCodeAt(i) ^ b.charCodeAt(i); return d === 0; };
async function conf() {
  const { data } = await db.from("admin_config").select("cle,valeur");
  return Object.fromEntries((data || []).map(r => [r.cle, r.valeur]));
}
async function jetonValide(j: string, c: Record<string, string>) {
  const [exp, sig] = String(j || "").split(".");
  if (!exp || !sig || Number(exp) < Date.now() || !c.secret) return false;
  return egal(sig, await hmac(c.secret, exp));
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: CORS });
  if (req.method !== "POST") return rep({ erreur: "méthode" }, 405);
  const b = await req.json().catch(() => ({}));
  const c = await conf();
  if (b.action === "etat") return rep({ configure: !!c.hash });
  if (b.action === "definir") {
    if (c.hash) return rep({ erreur: "Le mot de passe est déjà défini." }, 403);
    const mdp = String(b.mot_de_passe || "");
    if (mdp.length < 10) return rep({ erreur: "Le mot de passe doit compter au moins 10 caractères." }, 400);
    const sel = alea(16);
    const { error } = await db.from("admin_config").insert([{ cle: "sel", valeur: sel }, { cle: "hash", valeur: await pbkdf2(mdp, sel) }, { cle: "secret", valeur: alea(32) }]);
    if (error) return rep({ erreur: "Le mot de passe est déjà défini." }, 403);
    const c2 = await conf(); const exp = String(Date.now() + 12 * 3600e3);
    return rep({ jeton: `${exp}.${await hmac(c2.secret, exp)}` });
  }
  if (b.action === "connexion") {
    if (!c.hash) return rep({ erreur: "Aucun mot de passe défini." }, 403);
    await new Promise(r => setTimeout(r, 400));
    if (!egal(await pbkdf2(String(b.mot_de_passe || ""), c.sel), c.hash)) return rep({ erreur: "Mot de passe incorrect." }, 401);
    const exp = String(Date.now() + 12 * 3600e3);
    return rep({ jeton: `${exp}.${await hmac(c.secret, exp)}` });
  }
  if (b.action === "donnees") {
    if (!(await jetonValide(b.jeton, c))) return rep({ erreur: "Session expirée." }, 401);
    const jours = Math.min(Math.max(parseInt(b.jours) || 30, 1), 3650);
    const grain = ["day", "week", "month", "year"].includes(b.grain) ? b.grain : "day";
    const { data, error } = await db.rpc("stats_visites", { jours, robots: !!b.robots, grain });
    if (error) return rep({ erreur: error.message }, 500);
    return rep(data);
  }
  return rep({ erreur: "action inconnue" }, 400);
});
