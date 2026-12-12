---
name: propilki-handoff
description: Close a topic cleanly - verify the real state of the work, rewrite personal/STATUS.md (short, local, gitignored) so a new session can resume after /clear, then suggest /clear. Use when a topic is finished or changes, or when the conversation gets long.
user-invocable: true
argument-hint: "[optional: the topic just finished]"
---

# Handoff

Make the next session able to start from `/clear` without losing anything.
Focus, when given: `$ARGUMENTS`.

## Steps

1. **Verify before writing**, read-only: `git status --short`,
   `git log --oneline -5`, `git log --oneline origin/main..HEAD`, and the current
   `personal/STATUS.md` if there is one. Take check results from this session's
   `gate.sh` output; do not rerun them just for the handoff. A claim you cannot
   verify is written as unverified, never as fact.
2. **Rewrite `personal/STATUS.md` whole** (create `personal/` if it is missing;
   replace, never append; at most 3 KB; no history, git has it):

   ```markdown
   # PROPILKI status (local, rewritten by /propilki-handoff)
   Last verified: YYYY-MM-DD HH:MM, from <what was checked>

   ## <topic>: <in progress | waiting | done, not pushed>
   - State: uncommitted / committed / pushed (a push to main is a production deploy)
   - Checks: types, lint, build (PASS / FAIL / not run)
   - Waiting on: <the user's decision, or nothing>
   - Next: 1. ... 2. ...
   - Files: <exact paths>

   ## Found, not fixed
   - <file:line, one line each>
   ```

   One section per open topic. Keep the topics this session did not touch. Delete
   what is finished and pushed. Run `date` for the timestamp.
3. **Durable facts go to memory**, not to STATUS.md: preferences, corrections and
   decisions with their why. Update the existing memory file instead of adding a
   duplicate. If nothing durable came up, write nothing.
4. **Report in the language the user writes in**, at most 6 lines: done, next,
   waiting for the user; then suggest `/clear`.

## Rules

- Writes only `personal/STATUS.md` and memory files. Never commits, pushes or deploys.
- No secrets in STATUS.md: name where a key is kept, never its value.
- `personal/STATUS.md` is loaded by the SessionStart hook in `.claude/settings.json`.
