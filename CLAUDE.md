# PROPILKI v3

## Project Overview
React + Vite + TypeScript SPA for a nail design business (PROPILKI). Online courses landing page and SOLO nail catalog with product detail pages. Deployed on Vercel at propilki.online.

## Tech Stack
- **Framework:** React 19 + TypeScript 6
- **Build:** Vite 6 (SWC plugin + Tailwind v4 plugin)
- **Styling:** Tailwind CSS 4 + shadcn/ui (accordion, badge, button, card)
- **Routing:** react-router-dom v6 (BrowserRouter)
- **State:** local React state (no external state library)
- **Data:** JSON-driven content in `src/data/*.json` (no backend, no API)
- **Analytics:** Vercel Web Analytics (`@vercel/analytics`, mounted in `App.tsx`)

## Project Structure
```
src/
  pages/              # Index (courses), Solo (nails), ProductPage, NotFound
  components/         # Shared: SiteHeader, SiteFooter, FAQAccordion, ReviewCarousel, SectionHeading,
                      #   CornerBadge, VideoModal, FaviconSwitcher, ScrollToHash
    nails/            # SOLO section
    online-courses/   # Courses section
    ui/               # shadcn/ui
  hooks/              # useDocumentTitle, useMetaDescription, useOpenGraph, useJsonLd, useCanonical, useSwipe
  data/               # propilki.json, solo.json, nailCatalog.json
  types/catalog.ts    # NailProduct
  lib/                # utils.ts (cn, assetUrl, imgSrcSet), site.ts (SITE base URL)
public/               # images/ (all WebP), videos/, favicons, sitemap.xml, robots.txt
docs/                 # ARCHITECTURE, CHANGELOG, COMPONENTS, DEPLOYMENT, PRODUCT
personal/STATUS.md    # Local handoff state (gitignored), loaded at session start
.claude/
  agents/             # 7 specialists: reviewer, deployer, designer, architect, optimizer, seo, docs
  skills/             # propilki-{orchestrate, validate, status, log-session, recall, handoff}
  commands/           # propilki-{housekeeping, deep-audit, update-docs}
  rules/              # Rules loaded only when matching files are opened (see below)
  bin/gate.sh         # Runs the checks, full output in .claude/logs/gates/
  hooks/              # Secrets scan, ESLint after edit, compaction instructions
  settings.json       # Tracked permissions (deny guardrails) + hooks
  settings.local.json # Local permission overrides (gitignored)
```

## Routes
- `/`: Online Courses (homepage)
- `/solo`: SOLO nail catalog
- `/product/:id`: Product detail page
- `*`: 404 fallback

## Commands
- `npm run dev`: dev server on port 8080
- `npm run build`: production build to dist/
- `npm run preview`: preview the production build
- `npm run lint`: ESLint
- `bash .claude/bin/gate.sh all`: types, lint and build in one go; prints only PASS/FAIL and the errors. Use it instead of running them one by one. There is no test suite. A bare `npx tsc --noEmit` checks nothing here (the root tsconfig has no files).

## File-Scoped Rules
Each file is the single source of truth for its topic. They load on their own when a matching file is opened; an agent that reviews a diff reads the ones it needs directly.

| File | Holds | Loads for |
|------|-------|-----------|
| `.claude/rules/components.md` | Code Review Checklist | `src/**/*.{ts,tsx}` |
| `.claude/rules/styling.md` | Locked Design System, Tailwind 4 pitfalls | `src/**/*.tsx`, `src/index.css` |
| `.claude/rules/data.md` | JSON content and image references | `src/data/`, `src/types/` |
| `.claude/rules/hosting.md` | Base path, rewrites, OG tags, headers, Node version | Vite, Vercel, `index.html`, SEO hooks |

## Images
Here and not in a rule file, because image work runs through shell commands, which do not load file-scoped rules.
- **Client photos:** never crop or edit the pixels. Move photos that do not fit to `public/images/unused/` (create it if missing), do not delete them.
- **Format:** strict WebP (no AVIF), at most 1600px, each with a `-640.webp` companion.
- Raw originals never go in `src/`: Tailwind scans it and the build breaks.

## Platform Constraints (not code-fixable, don't flag as bugs)
- **Render-blocking CSS:** inherent to a Vite SPA; the CSS is tiny (~10KB gz).
- **Backlinks:** external SEO, not code.

## External Systems & Write Policy
**Git is the single source of truth.** No database, CMS, API or edge functions, so there is nothing to pull from or write to; every write is a local repo file. The only outside service in the code is Vercel Web Analytics, which just receives page views. If a backend or CMS is ever added, declare its write policy and a `propilki-pull-*` layer here.

## Tooling Cadence (`.claude/`)
| When | Run |
|------|-----|
| Before every push / deploy | `/propilki-orchestrate` (pre-deploy GO/NO-GO gate) |
| When a topic ends, before `/clear` | `/propilki-handoff` (rewrites `personal/STATUS.md`) |
| After catalog / JSON edits | `/propilki-validate` |
| After changing counts / deps / routes | `/propilki-update-docs` (reconcile docs to code) |
| Weekly / after a big batch | `/propilki-housekeeping` (structure + hygiene) |
| Monthly / before a milestone | `/propilki-deep-audit` (verified findings go to `docs/TODO.md`, created on the first run) |
| End of a substantive session | `/propilki-log-session` (persist findings to memory) |

- **Boundaries:** `/propilki-orchestrate` is the fast code/SEO/deploy gate on the diff. `/propilki-deep-audit` is the periodic audit with adversarial verification. `/propilki-housekeeping` owns structure, `.claude` currency, orphans and weight. `/propilki-update-docs` owns doc content. `/propilki-handoff` saves where the work stands; `/propilki-log-session` saves lasting knowledge.
- **Report-only by default.** Agents that can edit (`seo`, `optimizer`, `designer`, `docs`) apply fixes only when explicitly asked, never silently during a gate.
- **Security audit: consciously skipped (decision, not omission).** Static site, no backend, server, DB or auth. The real surface is covered by `seo` + `reviewer`, the `validate-preedit-secrets` hook and `permissions.deny`. Add a `/propilki-audit-security` command only if a backend, API or auth is ever introduced.
