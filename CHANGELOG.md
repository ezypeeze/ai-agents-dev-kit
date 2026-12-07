# Changelog

Newest first, one line per change the user would notice. `[install]` marks a change that needs `install.sh` to run again (G66).

## 2026-12-07

- Per-artifact languages in `org.yaml` (`language`: tickets, PRs, commits, code comments, docs) and ticket, PR and commit templates that onboard writes into the org's `.claude/templates/`; run `/dev-kit:onboard org --reconfigure` to add them to an existing org.
- [install] Herdr (optional): a `Dev kit` layout whose sidebar has one row per org, the shown org's spaces with their agents, and the other orgs' agents at the bottom; tabs keep Herdr's own names and icons.
- `/dev-kit:wide-build`: a saved workflow for wide tickets (a builder per slice, a review and fix round per slice, then the verifier); only the user starts it.
- The stage skills (define to done), the tracker, git-host and observe adapters, onboard, wiki, tidy, brainstorm, the carried skills, the verifier, architect and builder agents, the client rules and the evals.
- [install] The guard hook and the global deny and ask rules (force push, `--no-verify`, `~/.claude.json`, destructive git and `rm -rf`).
- [install] First skeleton: the `dev-kit` and `dev-kit-client` plugins, the org schema, adapter declarations and the one-command installer.
