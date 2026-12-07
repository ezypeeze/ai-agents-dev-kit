# Org: {{name}}

Sessions for this org start in this folder.

- Stages, gates, git, tracker, environments and release: `$DEVKIT_ORG_CONFIG` (this folder's `.claude/org.yaml`). Gates there are binding.
- Tickets go through `dev-kit:tracker`, branches, PRs and releases through `dev-kit:git-host`, health through `dev-kit:observe`; never call the tracker or the git host another way.
- Worktrees: `$DEVKIT_WORKTREES/<ticket>/<repo>`, always absolute paths.
- Tickets, PRs and commits use the templates in `.claude/templates/` and the languages in `org.yaml` (`language`).
- <!-- Who owns the tracker and what the agent may write there. -->
- What must stay on this machine (accounts, IDs, URLs, reviewers) is in `CLAUDE.local.md`.

## Conventions

<!-- Written by onboard from the user's answers. -->
