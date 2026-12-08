#!/usr/bin/env bash
# SessionStart (G66, B16): one line when the kit has an [install] change this machine has not applied, and one
# when a release marked repos changed the docs layout since repo-context wrote this repo's (its index names the version).
state=${XDG_CONFIG_HOME:-$HOME/.config}/ai-agents-dev-kit/state.json
log=${CLAUDE_PLUGIN_ROOT:-$(dirname "$0")/..}/CHANGELOG.md
{ [ -f "$state" ] && [ -f "$log" ]; } || exit 0
top=$(git rev-parse --show-toplevel 2>/dev/null) && m=$(grep -hoE 'dev-kit docs: [0-9][0-9A-Za-z.-]*' "$top/AGENTS.md" "$top/CLAUDE.local.md" 2>/dev/null | head -1 | cut -d' ' -f3) &&
  r=$(awk -v m="$m" 'index($0, "## [" m "]") == 1 || index($0, "## " m " ") == 1 { exit } /\*\*repos:\*\*/ { n++ } END { print n + 0 }' "$log") &&
  [ "$r" -gt 0 ] && echo "The dev kit changed how repo docs are laid out ($r change(s) since this repo's): run /dev-kit:onboard repo here."
seen=$(jq -r '.changelog // 0' "$state" 2>/dev/null) || exit 0
new=$(( $(grep -c '^[-*] ' "$log") - seen ))
[ "$new" -gt 0 ] || exit 0
n=$(grep '^[-*] ' "$log" | head -n "$new" | grep -cE '\[install\]|\*\*install:\*\*')
[ "$n" -eq 0 ] || echo "The dev kit has $n change(s) that need install.sh: run the install command from the kit's README again."
exit 0
