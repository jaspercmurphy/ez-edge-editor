// Lets the web version open without internet. The newest page is always tried first;
// the saved copy is used when there is no connection or it takes too long.
const CACHE = 'ez-edge-app-v1', FILES = ['./', 'manifest.webmanifest', 'icon-192.png', 'icon-512.png'], WAIT = 4000;
self.addEventListener('install', e => { self.skipWaiting(); e.waitUntil(caches.open(CACHE).then(c => c.addAll(FILES))); });
self.addEventListener('activate', e => e.waitUntil((async () => {
  for (const k of await caches.keys()) if (k.startsWith('ez-edge-app-') && k !== CACHE) await caches.delete(k);
  await self.clients.claim();
})()));
self.addEventListener('fetch', e => {
  const r = e.request, url = new URL(r.url);
  if (r.method !== 'GET' || !url.href.startsWith(self.registration.scope)) return;
  const key = r.mode === 'navigate' ? './' : r;
  const fresh = fetch(r).then(async res => { if (res.ok) { const copy = res.clone(); await (await caches.open(CACHE)).put(key, copy); } return res; });
  e.waitUntil(fresh.catch(() => {}));
  e.respondWith((async () => {
    const saved = await (await caches.open(CACHE)).match(key, { ignoreSearch: true });
    if (!saved) return fresh;
    return Promise.race([fresh.catch(() => saved), new Promise(ok => setTimeout(ok, WAIT, saved))]);
  })());
});
