#!/usr/bin/env bash
# PostToolUse (Write|Edit) hook: lint the edited .ts/.tsx file and hand the errors
# to Claude. At exit 0 plain stdout never reaches Claude on this event, only
# hookSpecificOutput.additionalContext does. Silent when the file is clean.
set -uo pipefail

root=${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/../.." && pwd)}
file=$(jq -r '.tool_input.file_path // .tool_response.filePath // empty' 2>/dev/null)
case "$file" in
  "$root"/*.ts | "$root"/*.tsx) ;;
  *) exit 0 ;;
esac
[ -f "$file" ] && cd "$root" || exit 0

# The local binary, not npx: npx would try to download eslint when it is missing.
out=$(NO_COLOR=1 node_modules/.bin/eslint --quiet --no-warn-ignored "$file" 2>&1)
code=$?
[ "$code" -eq 0 ] && exit 0

if [ "$code" -eq 1 ]; then
  title="ESLint errors in the file just edited, fix them:"
else
  title="ESLint could not run (exit $code), so this edit was NOT linted. If node_modules is broken, run npm ci:"
fi
printf '%s\n' "$out" | head -n 40 | jq -Rs --arg t "$title" \
  '{hookSpecificOutput: {hookEventName: "PostToolUse", additionalContext: ($t + "\n" + .)}}'
exit 0
