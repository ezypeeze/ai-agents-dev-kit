# Git host contract (G62, G74)

The `dev-kit:git-host` skill implements these operations, with one adapter per host in `shared/skills/git-host/adapters/` (`github` with `gh`, `bitbucket` with `bkt`, `local` with plain `git`) or in the org's `.claude/adapters/git-host/` (`adapter.md`); `org.yaml` names the adapter (`git: { adapter: github }`). Stage skills ask for `dev-kit:git-host` and an operation by name. Base branch, branch pattern and merge type come from the `git` section of `$DEVKIT_ORG_CONFIG`.

| Operation | Input | Output | Notes |
|---|---|---|---|
| `branch` | absolute repo path, ticket key, type, slug | the worktree path and branch | `git -C <repo> worktree add "$DEVKIT_WORKTREES/<ticket>/<repo>" -b <branch> origin/<base>`, after a fetch (G46). |
| `open-pr` | worktree path, title, body | the PR URL | Pushes the work branch first. The title and body follow the org's rules. |
| `status` | PR URL or branch | state, CI checks, mergeability, conflicts | Read only. |
| `comments` | PR URL | review comments, unresolved first | Read only. |
| `merge` | PR URL | the merge commit | Always behind the `merge` gate (`ask`, G32), with the org's merge type. Never on a red CI. |
| `deploy` | repo, environment, ref | the run, or what the user must run | Runs the environment's `deploy.name` workflow with `deploy.inputs`, behind the `deploy` gate (G98). |
| `release` | repo, bump | the run or tag | Runs the `release.trigger` of `org.yaml` (G76), with `release.inputs`, behind the `release` gate. |

Push, PR, merge, deploy and release follow the gates of the same names in `org.yaml`; the adapter declares the permission patterns of each, and `install.sh` turns the `ask` ones into rules (G73). The guard refuses a push or merge while a `DF:` comment is in the diff (G19).
