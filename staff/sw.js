const C='aun-staff-v6', F=['./','./index.html','./manifest.webmanifest','../assets/logo.png','../assets/hero.jpg','../assets/icon192.png'];
self.addEventListener('install',e=>{e.waitUntil(caches.open(C).then(c=>c.addAll(F)));self.skipWaiting();});
self.addEventListener('activate',e=>{e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(x=>x!==C).map(x=>caches.delete(x)))));self.clients.claim();});
self.addEventListener('fetch',e=>{const u=new URL(e.request.url);if(e.request.method!=='GET'||u.origin!==location.origin)return;
e.respondWith(caches.open(C).then(c=>c.match(e.request).then(h=>{const n=fetch(e.request).then(r=>{if(r.ok)c.put(e.request,r.clone());return r;}).catch(()=>h);return h||n;})));});
self.addEventListener('push',e=>{let d={};try{d=e.data.json();}catch{d={title:'AUN Staff',body:e.data&&e.data.text()};}
e.waitUntil(self.registration.showNotification(d.title||'AUN Staff',{body:d.body||'',icon:'../assets/icon192.png',badge:'../assets/icon192.png',data:{url:d.url||'./'},tag:'aun-cand',renotify:true}));});
self.addEventListener('notificationclick',e=>{e.notification.close();const u=new URL(e.notification.data.url||'./',self.registration.scope).href;
e.waitUntil(clients.matchAll({type:'window',includeUncontrolled:true}).then(l=>{for(const c of l){if('focus' in c){c.navigate(u);return c.focus();}}return clients.openWindow(u);}));});
