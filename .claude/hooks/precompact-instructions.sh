#!/usr/bin/env bash
# PreCompact hook: plain stdout at exit 0 becomes the instructions for the
# compaction summary (this event has no additionalContext). Project facts do not
# belong here: CLAUDE.md is loaded again from disk after compaction.
cat <<'TXT'
Keep in the summary:
- the user's current request, word for word where the wording matters, and every decision or correction they gave
- what is done, what is in progress, and the next step
- files changed, and for each: uncommitted, committed or pushed
- what the user approved (commit, push, deploy) and what still waits for their answer
- check results (types, lint, build) with the log path, and anything that failed or was not verified
- problems found but not fixed, with file and line
- processes started in this session, by port or process id

Leave out: what CLAUDE.md and .claude/rules already say (stack, routes, structure, design rules), full file contents, and long command output.
TXT
