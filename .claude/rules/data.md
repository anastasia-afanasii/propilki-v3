---
paths:
  - "src/data/*.json"
  - "src/types/*.ts"
---

# Content data

- The JSON shape must match the Props type of the component that reads it; products match `NailProduct` in `src/types/catalog.ts`. Change both sides together.
- Image paths are relative to `public/` (`images/nails/...`), with no leading slash.
- Every referenced `foo.webp` needs its `foo-640.webp` companion in the same folder.
- After an edit run `/propilki-validate`.
