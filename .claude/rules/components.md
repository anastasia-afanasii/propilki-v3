---
paths:
  - "src/**/*.{ts,tsx}"
---

# Code Review Checklist

- [ ] Image and asset paths go through `assetUrl()` from `@/lib/utils`, which adds `import.meta.env.BASE_URL`; never a bare `/images/...`
- [ ] Every `<img>` has alt text; hero = eager, below the fold = lazy
- [ ] Responsive images use `imgSrcSet()` (pairs `foo.webp` with `foo-640.webp`)
- [ ] New routes are added in `src/App.tsx` only; Vercel's rewrite serves `index.html` for any path
- [ ] Text and data come from `src/data/*.json`; the site address comes from `SITE` in `src/lib/site.ts`, no other hardcoded site URLs (except the OG tags in `index.html`)
- [ ] No `as any`; proper TypeScript types
- [ ] Mobile responsive (`sm:`, `md:`, `lg:` prefixes)
- [ ] aria-label on icon-only buttons
- [ ] New shared logic becomes a shared component or hook, not a copy
