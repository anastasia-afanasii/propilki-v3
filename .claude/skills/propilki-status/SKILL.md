---
name: propilki-status
description: Quick project health check — git status, lint, build, and open issues in one shot
user-invocable: true
---

Run a quick project health check:

1. **Git** — `git status` and `git log --oneline -5`; note commits ahead of `origin/main`.
2. **Types, lint, build**: `bash .claude/bin/gate.sh all`. Report its PASS/FAIL lines and the errors it prints.
3. **Bundle size**: take the gzip sizes of the main JS and CSS with `grep` from the build log the gate names. Do not read whole logs.

Output a one-screen summary:
```
Git:   [branch] — [clean / N uncommitted] — [N ahead of origin]
Lint:  [pass / N errors]
Build: [pass/fail] — JS: X KB gz, CSS: X KB gz
Types: [pass / N errors]
```
