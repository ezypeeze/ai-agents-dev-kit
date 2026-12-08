#!/usr/bin/env bash
# SessionStart (G66): one line, only when the kit has an [install] change this machine has not applied.
state=${XDG_CONFIG_HOME:-$HOME/.config}/ai-agents-dev-kit/state.json
log=${CLAUDE_PLUGIN_ROOT:-$(dirname "$0")/..}/CHANGELOG.md
{ [ -f "$state" ] && [ -f "$log" ]; } || exit 0
seen=$(jq -r '.changelog // 0' "$state" 2>/dev/null) || exit 0
new=$(( $(grep -c '^[-*] ' "$log") - seen ))
[ "$new" -gt 0 ] || exit 0
n=$(grep '^[-*] ' "$log" | head -n "$new" | grep -cE '\[install\]|\*\*install:\*\*')
[ "$n" -eq 0 ] || echo "The dev kit has $n change(s) that need install.sh: run the install command from the kit's README again."
exit 0
