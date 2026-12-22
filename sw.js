const V="habitat-v2";
const SHELL=["./","logo.png","icon-192.png","icon-512.png","icon-maskable-192.png","apple-touch-icon.png","manifest.webmanifest"];
self.addEventListener("install",e=>{e.waitUntil(caches.open(V).then(c=>Promise.all(SHELL.map(u=>c.add(u).catch(()=>{})))).then(()=>self.skipWaiting()))});
self.addEventListener("activate",e=>{e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(x=>x!==V).map(x=>caches.delete(x)))).then(()=>self.clients.claim()))});
self.addEventListener("fetch",e=>{
  const r=e.request;
  if(r.method!=="GET"||new URL(r.url).origin!==location.origin)return;
  if(r.mode==="navigate"){
    e.respondWith(fetch(r).then(x=>{const y=x.clone();caches.open(V).then(c=>c.put("./",y));return x}).catch(()=>caches.match("./")));
    return}
  e.respondWith(caches.match(r).then(m=>{
    const n=fetch(r).then(x=>{if(x.ok){const y=x.clone();caches.open(V).then(c=>c.put(r,y))}return x}).catch(()=>m);
    return m||n}))});
