// İnternet varsa həmişə təzə səhifə, yoxdursa yaddaşdakı. Video və APK yaddaşa yığılmır.
const K='iksir2';
addEventListener('install',e=>{skipWaiting();e.waitUntil(caches.open(K).then(c=>c.addAll(['./','fonts/fonts.css','manifest.webmanifest','ikon/192.png'])))});
addEventListener('activate',e=>e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(x=>x!==K).map(x=>caches.delete(x)))).then(()=>clients.claim())));
addEventListener('fetch',e=>{
  const u=new URL(e.request.url);
  if(e.request.method!=='GET'||u.origin!==location.origin||/\.(apk|mp4|jpg)$/.test(u.pathname))return;
  const sehife=e.request.mode==='navigate',acar=sehife?'./':e.request;
  const yaddas=()=>caches.match(acar);
  const sebeke=()=>fetch(e.request).then(r=>{if(r.status===200){const k=r.clone();e.waitUntil(caches.open(K).then(c=>c.put(acar,k)))}return r});
  if(u.pathname.endsWith('.woff2')){e.respondWith(yaddas().then(r=>r||sebeke()));return}
  // zəif internetdə 3 saniyədən çox gözlətmə
  e.respondWith(new Promise((ok,no)=>{const t=setTimeout(()=>yaddas().then(r=>r&&ok(r)),3000);
    sebeke().then(r=>{clearTimeout(t);ok(r)},x=>{clearTimeout(t);yaddas().then(r=>r?ok(r):no(x))})}));
});
