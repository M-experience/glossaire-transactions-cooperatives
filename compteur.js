// Compteur de fréquentation du glossaire (page vue envoyée à la fonction Supabase « visite »)
(function(){
  const URL_F = "https://jfzyjxtvmambpntpwjrr.supabase.co/functions/v1/visite";
  const CLE = "sb_publishable_UjuNUsU-SOe6E18QKl18Yg_mXimkrKz";
  let minuterie = null, dernier = null;
  const id = (stock, cle)=>{ try{ let v = stock.getItem(cle); if(!v){ v = (crypto.randomUUID ? crypto.randomUUID() : String(Math.random()).slice(2)+Date.now()); stock.setItem(cle, v); } return v; }catch(e){ return null; } };
  function envoyer(chemin){
    try{ if(localStorage.getItem("sans-compteur")) return; }catch(e){}
    if(chemin===dernier) return; dernier = chemin;
    fetch(URL_F, {method:"POST", keepalive:true, headers:{"Content-Type":"application/json", apikey:CLE},
      body: JSON.stringify({chemin, referent: document.referrer || null, langue: navigator.language, ecran: `${screen.width}x${screen.height}`,
        visiteur: id(localStorage, "visiteur"), session: id(sessionStorage, "session")})}).catch(()=>{});
  }
  window.compterVisite = function(chemin){ clearTimeout(minuterie); minuterie = setTimeout(()=>envoyer(chemin), 1200); };
  const s = document.currentScript;
  if(s && s.dataset.auto !== undefined) window.compterVisite(location.pathname + location.search);
})();
