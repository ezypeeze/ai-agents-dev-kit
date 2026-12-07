#!/usr/bin/env bash
# Builds a fake org in the eval workspace from the case's fixture (G80); run by `claude plugin eval --scaffold`.
# Usage: scaffold.sh <fixture>, from each case's own scaffold.sh, in the eval workspace.
set -euo pipefail
fx=$(cd "$(dirname "$0")/orgs/$1" && pwd -P); m=$fx/manifest.yaml; base=$(yq .base "$m")
for i in $(seq 0 $(($(yq '.repos | length' "$m") - 1))); do
  r=$(yq ".repos[$i].name" "$m"); git init -q -b "$base" "$r"
  git -C "$r" config user.email dev@example.com; git -C "$r" config user.name dev
  yq -o=json ".repos[$i].files // {}" "$m" | jq -r 'keys[]' | while IFS= read -r f; do
    mkdir -p "$r/$(dirname "$f")"; yq ".repos[$i].files[\"$f\"]" "$m" > "$r/$f"
  done
  git -C "$r" add -A; git -C "$r" commit -qm "chore: start"
  yq ".repos[$i].commits // [] | .[]" "$m" | while IFS= read -r c; do git -C "$r" commit -q --allow-empty -m "$c"; done
  u=$(yq ".repos[$i].remote // \"\"" "$m")
  if [ -n "$u" ]; then
    git -C "$r" remote add origin "$u"; git -C "$r" update-ref "refs/remotes/origin/$base" HEAD
    git -C "$r" symbolic-ref refs/remotes/origin/HEAD "refs/remotes/origin/$base"
  fi
done
if [ "$(yq '.org_yaml // false' "$m")" = true ]; then mkdir -p .claude; cp "$fx/expected.org.yaml" .claude/org.yaml; fi
if [ -d "$fx/tickets" ]; then mkdir -p .tickets; cp "$fx"/tickets/*.md .tickets/; fi
