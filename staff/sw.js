const C='aun-staff-v11', D='aun-data', F=['./','./index.html','./manifest.webmanifest','../assets/logo.png','../assets/hero.jpg','../assets/icon192.png'];
const API='https://script.google.com/macros/s/AKfycbyyez0eCxmULaXQZLBeKNred4rqNOjVCdO2UgeufV1OEioV5kXVNjT-zWaljCEAi4NohQ/exec';
self.addEventListener('install',e=>{e.waitUntil(caches.open(C).then(c=>c.addAll(F)));self.skipWaiting();});
self.addEventListener('activate',e=>{e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(x=>x!==C&&x!==D).map(x=>caches.delete(x)))));self.clients.claim();});
self.addEventListener('fetch',e=>{const u=new URL(e.request.url);if(e.request.method!=='GET'||u.origin!==location.origin||u.pathname.endsWith('/__data'))return;
e.respondWith(caches.open(C).then(c=>c.match(e.request).then(h=>{const n=fetch(e.request).then(r=>{if(r.ok)c.put(e.request,r.clone());return r;}).catch(()=>h);return h||n;})));});
// appena arriva la notifica scarico già la lista, così aprendo l'app la candidatura c'è subito
async function prefetch(){try{const c=await caches.open(D);const p=await c.match('pin');if(!p)return;const pin=await p.text();
const r=await fetch(API,{method:'POST',headers:{'Content-Type':'text/plain;charset=utf-8'},body:JSON.stringify({action:'list',pin})});const j=await r.json();
if(j&&j.ok)await c.put('list',new Response(JSON.stringify({t:Date.now(),items:j.items}),{headers:{'Content-Type':'application/json'}}));}catch(e){}}
self.addEventListener('push',e=>{let d={};try{d=e.data.json();}catch{d={title:'AUN Staff',body:e.data&&e.data.text()};}
e.waitUntil(Promise.all([self.registration.showNotification(d.title||'AUN Staff',{body:d.body||'',icon:'../assets/icon192.png',badge:'../assets/icon192.png',data:{url:d.url||'./'},tag:'aun-cand',renotify:true}),prefetch()]));});
self.addEventListener('notificationclick',e=>{e.notification.close();let u=new URL(e.notification.data.url||'./',self.registration.scope);if(u.origin!==location.origin||!u.pathname.startsWith(new URL(self.registration.scope).pathname))u=new URL('./',self.registration.scope);const r=u.searchParams.get('r');
e.waitUntil(clients.matchAll({type:'window',includeUncontrolled:true}).then(l=>{for(const c of l){if('focus' in c){c.postMessage({open:r?+r:0});return c.focus();}}return clients.openWindow(u.href);}));});
