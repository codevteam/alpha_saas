const CACHE_NAME = "alpha-cache-v1";

const ASSETS = [
    "/",
    "/manifest.json",
    "/apple-touch-icon.png",
    "/offline.html"
];

self.addEventListener("install", (event) => {
    event.waitUntil(
        caches.open(CACHE_NAME).then((cache) => {
            return cache.addAll(ASSETS);
        })
    );
});

self.addEventListener("activate", (event) => {
    event.waitUntil(
        caches.keys().then((keys) =>
            Promise.all(
                keys
                    .filter((key) => key !== CACHE_NAME)
                    .map((key) => caches.delete(key))
            )
        )
    );
});

self.addEventListener("fetch", (event) => {
    const req = event.request;

    // API را cache نکن
    if (req.url.includes("/api/")) {
        return;
    }

    // strategy: network first with fallback
    event.respondWith(
        fetch(req)
            .then((res) => {
                const cloned = res.clone();
                caches.open(CACHE_NAME).then((cache) => cache.put(req, cloned));
                return res;
            })
            .catch(() => caches.match(req).then((cached) => cached || caches.match("/offline.html")))
    );
});
