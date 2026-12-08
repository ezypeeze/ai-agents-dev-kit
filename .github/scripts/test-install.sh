#!/usr/bin/env bash
# install.sh in a sandbox HOME (G40, G65, G72): a run, a second run that changes nothing, a clean --check,
# a manual change that --check finds, and --uninstall back to the start. Runs on a copy of the kit with no .git.
set -uo pipefail
src=$(cd "$(dirname "$0")/../.." && pwd)
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
mkdir -p "$t/kit" && (cd "$src" && git ls-files -z | xargs -0 tar -cf -) | tar -xf - -C "$t/kit"
export HOME=$t/sandbox XDG_CONFIG_HOME=$t/sandbox/.config CLAUDE_CONFIG_DIR=$t/sandbox/.claude HERDR_APP_HOME=$t/none
s=$CLAUDE_CONFIG_DIR/settings.json
mkdir -p "$CLAUDE_CONFIG_DIR" && echo '{"theme":"dark"}' > "$s"
fail() { echo "install test: $*"; exit 1; }
i() { "$t/kit/install.sh" "$@" < /dev/null > "$t/out.log" 2>&1; }

i || { cat "$t/out.log"; fail "the first run failed"; }
[ -L "$CLAUDE_CONFIG_DIR/CLAUDE.md" ] || fail "the global rules are not linked"
jq -e '.enabledPlugins["dev-kit@ai-agents-dev-kit"] and .theme == "dark" and (.permissions.deny | length > 0)' "$s" > /dev/null ||
  fail "the user settings were not merged"
{ i && grep -q "Nothing to change" "$t/out.log"; } || { cat "$t/out.log"; fail "a second run changed something"; }
i --check || { cat "$t/out.log"; fail "--check is not clean after a run"; }
jq 'del(.permissions.deny[0])' "$s" > "$t/s.json" && cp "$t/s.json" "$s"
i --check && fail "--check missed a removed deny rule"
i --uninstall || { cat "$t/out.log"; fail "--uninstall failed"; }
[ ! -e "$CLAUDE_CONFIG_DIR/CLAUDE.md" ] || fail "--uninstall left the global link"
jq -e '. == {"theme":"dark"}' "$s" > /dev/null || { cat "$s"; fail "--uninstall did not restore the settings"; }
echo "install tests: passed"
