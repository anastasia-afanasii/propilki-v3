#!/usr/bin/env bash
# Run a check with its full output in a log file and print only PASS/FAIL, plus
# the error lines on a failure. Exits with the command's own exit code.
#
#   bash .claude/bin/gate.sh all                       types, lint and build
#   bash .claude/bin/gate.sh <label> -- <command...>   any single command
#
# The project has no test suite; when one is added, add it to "all" below.
# Logs: .claude/logs/gates/ (gitignored). Read one with sed -n or grep, never whole.
set -uo pipefail
usage="usage: gate.sh all | gate.sh <label> -- <command...>"
label=${1:?$usage}
shift
root=$(cd "$(dirname "$0")/../.." && pwd)
self="$root/.claude/bin/gate.sh"
cd "$root" || exit 2
export NO_COLOR=1

if [ "$label" = "all" ] && [ $# -eq 0 ]; then
  bin=node_modules/.bin
  rc=0
  # The root tsconfig.json has "files": [], so a bare `tsc --noEmit` checks nothing.
  bash "$self" types-app -- "$bin/tsc" -p tsconfig.app.json --noEmit || rc=1
  bash "$self" types-node -- "$bin/tsc" -p tsconfig.node.json --noEmit || rc=1
  bash "$self" lint -- npm run lint -- --quiet || rc=1
  bash "$self" build -- npm run build || rc=1
  exit "$rc"
fi

[ "${1:-}" = "--" ] && shift
[ $# -gt 0 ] || { echo "$usage" >&2; exit 2; }
dir=${GATE_LOG_DIR:-"$root/.claude/logs/gates"}
mkdir -p "$dir"
log="$dir/$(date +%Y%m%d-%H%M%S)-${label//[^A-Za-z0-9._-]/_}.log"
start=$(date +%s)
"$@" >"$log" 2>&1
code=$?
secs=$(( $(date +%s) - start ))
if [ "$code" -eq 0 ]; then
  echo "PASS $label (${secs}s) log: ${log#"$root"/}"
  exit 0
fi
echo "FAIL $label (exit $code, ${secs}s) log: ${log#"$root"/}"
# Error lines, plus the bare file paths ESLint prints above its errors.
errs=$(grep -nE '(error|Error|ERROR|FAIL|failed|Failed|not found|✗|×|^/.*\.tsx?$)' "$log" \
  | grep -vE '(^|[^0-9])0 (failed|errors?)' | head -n "${GATE_ERR_LINES:-30}")
if [ -n "$errs" ]; then
  echo "$errs"
else
  echo "(no error line matched, tail of the log:)"
  tail -n 15 "$log"
fi
exit "$code"
