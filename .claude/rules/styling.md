---
paths:
  - "src/**/*.tsx"
  - "src/index.css"
---

# Locked Design System

Single source of truth: agents and skills enforce this file, they do not restate it.

- **Colours:** black / white / gray ONLY. Never introduce other colours (product colour *swatches* in catalog data are the only exception).
- **Typography:** single Inter font; hierarchy through size and weight contrast.
- **Corners:** `rounded-none` for product cards, catalog controls and product page buttons; `rounded-lg` for photos, cards and panels; `rounded-full` for dots, pills and badges. `rounded-xl` / `rounded-2xl` exist only on a few large SOLO section blocks; do not add more.
- **Shadows:** soft and sparing (`shadow-sm`, occasional `shadow-md`).
- **Spacing:** generous whitespace. **Animations:** subtle (`hover:scale-105`, `transition-all`).
- **Style:** minimalist and understated, not decorative.

# Tailwind 4

- No `tailwind.config.ts`: the config is the `@theme` block in `src/index.css`.
- Tailwind 4 removed the default `cursor: pointer`. `src/index.css` sets it for links, buttons, `[role="button"]`, `summary` and `select`; any other clickable element needs `cursor-pointer`.
