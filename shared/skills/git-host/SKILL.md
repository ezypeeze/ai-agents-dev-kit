---
name: git-host
description: Branches, pull requests, CI status, review comments, merges and releases through one contract, whatever the git host is (GitHub, Bitbucket, a local repo, or an adapter the org adds). Stage skills call it by operation. Use whenever a work branch, PR, CI run, merge or release is involved.
---

# Git host

The contract is fixed; the adapter is the org's. Never open, merge or release another way.

`$DEVKIT_ORG_CONFIG` is the org's `org.yaml`; when it is unset, use `.claude/org.yaml` in the session's folder or the nearest folder above it. With none, say so in one line, propose `/dev-kit:onboard org`, and stop: never guess a tracker, a host or a gate.

1. Read the settings: `yq '.git' "$DEVKIT_ORG_CONFIG"` (`adapter`, `base`, `branch` pattern, `merge` type) and `yq '.release' "$DEVKIT_ORG_CONFIG"`.
2. Read the org's own `<org folder>/.claude/adapters/git-host/<adapter>.md` when it exists, else `adapters/<adapter>.md` in this skill's folder (G98), and follow its recipe for the operation. The org folder is two levels above `$DEVKIT_ORG_CONFIG`.

| Operation | Input | Output |
|---|---|---|
| `branch` | absolute repo path, ticket key, type, slug | the worktree path and branch |
| `open-pr` | worktree path, title, body | the PR URL |
| `status` | PR or branch | state, CI checks, mergeability, conflicts |
| `comments` | PR | review comments, unresolved first |
| `merge` | PR | the merge commit |
| `deploy` | repo, environment, ref | the deploy run, or what the user must run |
| `release` | repo, bump | the release run or tag |

## Rules for every adapter

- `branch`: fetch first, then `git -C "<repo>" worktree add "$DEVKIT_WORKTREES/<ticket>/<repo name>" -b <branch> origin/<base>`, with the branch from the `branch` pattern (`{type}`, `{ticket}`, `{slug}`: lowercase, hyphens, under 40 characters). Paths are always absolute (G46).
- `open-pr` pushes the work branch first. Title and body are in `language.prs` of `org.yaml` (missing means `en`); the body follows the repo's own PR template when it has one (`.github/pull_request_template.md` or similar), else `<org folder>/.claude/templates/pr.md`, else `templates/pr.md` in this skill's folder, and always lists the criteria with their proof.
- Commits, wherever they are made: subject and body in `language.commits`, rules from `<org folder>/.claude/templates/commit.md`, else `templates/commit.md` in this skill's folder; the repo's own history style wins.
- `merge` is always ask (G32), uses the org's merge type, and never runs on a red CI or with a review comment left (the guard refuses it).
- `deploy` runs the environment's `deploy.name` workflow on `ref` with `deploy.inputs`, behind the `deploy` gate; an adapter with no way to run it tells the user the exact workflow, ref and inputs, and waits.
- `release` runs only the trigger in `release.trigger`, with `release.inputs` (`{bump}` is the computed bump), behind the `release` gate.
- Push, PR, merge and release follow the gates of the same names; the adapter's permission patterns are the ask rules (G73).
