---
paths:
  - "vercel.json"
  - "vite.config.ts"
  - "index.html"
  - "package.json"
  - ".nvmrc"
  - "src/App.tsx"
  - "src/hooks/use{Canonical,OpenGraph,JsonLd}.ts"
---

# Hosting and build

- `base: "/"` in `vite.config.ts` (custom domain) affects every asset path and the router `basename`.
- Deep links work through the `vercel.json` rewrite (`/(.*)` to `/index.html`); no legacy SPA-redirect hack.
- The default OG tags in `index.html` are hardcoded to propilki.online; per-route tags use `SITE` from `src/lib/site.ts`.
- CDN and HSTS come with Vercel. Custom response headers and security headers go in `vercel.json` `headers` (none are set today).
- The build's Node version is set in Vercel Project Settings, or by `engines.node` in `package.json` (not set today). Vercel does not read `.nvmrc`; that file (22) is for local `nvm`.
- A Vite or ecosystem major upgrade is not blocked; treat it as a normal, deliberate task.
