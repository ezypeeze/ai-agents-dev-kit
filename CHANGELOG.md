# Changelog

Newest first. From 0.1.0 on, release-please writes each release from the conventional commits; an entry marked `install` (or `[install]` below) needs `install.sh` to run again (G66, G92).

## [0.2.0](https://github.com/ezypeeze/ai-agents-dev-kit/compare/v0.1.0...v0.2.0) (2026-12-08)


### ⚠ BREAKING CHANGES

* replace `skill: dev-kit:staging` with `skill: dev-kit:environment` in each org's .claude/org.yaml.

### Features

* one environment stage for any number of test environments ([#16](https://github.com/ezypeeze/ai-agents-dev-kit/issues/16)) ([f70a42c](https://github.com/ezypeeze/ai-agents-dev-kit/commit/f70a42cd8798ab5694eb33e7897e1f18d207aa75))


### Fixes

* **install:** first-run answers, org candidates and the changelog ([#11](https://github.com/ezypeeze/ai-agents-dev-kit/issues/11)) ([d6dc43e](https://github.com/ezypeeze/ai-agents-dev-kit/commit/d6dc43e4bef715cb66ce3351351a1bce4a4c0915))
* **install:** reconfigure an org.yaml a release no longer accepts ([#12](https://github.com/ezypeeze/ai-agents-dev-kit/issues/12)) ([bb51e17](https://github.com/ezypeeze/ai-agents-dev-kit/commit/bb51e17e15ae90a96e04631a09eeabaf6851b541))


### Docs

* add a backlog of ideas taken from superpowers ([#15](https://github.com/ezypeeze/ai-agents-dev-kit/issues/15)) ([7626b0a](https://github.com/ezypeeze/ai-agents-dev-kit/commit/7626b0ad7c253e0bb0314e13bc07eaa0add461de))

## 0.1.0 (2026-12-07)

- Per-artifact languages in `org.yaml` (`language`: tickets, PRs, commits, code comments, docs) and ticket, PR and commit templates that onboard writes into the org's `.claude/templates/`; run `/dev-kit:onboard org --reconfigure` to add them to an existing org.
- [install] Herdr (optional): a `Dev kit` layout whose sidebar has one row per org, the shown org's spaces with their agents, and the other orgs' agents at the bottom; tabs keep Herdr's own names and icons.
- `/dev-kit:wide-build`: a saved workflow for wide tickets (a builder per slice, a review and fix round per slice, then the verifier); only the user starts it.
- The stage skills (define to done), the tracker, git-host and observe adapters, onboard, wiki, tidy, brainstorm, the carried skills, the verifier, architect and builder agents, the client rules and the evals.
- [install] The guard hook and the global deny and ask rules (force push, `--no-verify`, `~/.claude.json`, destructive git and `rm -rf`).
- [install] First skeleton: the `dev-kit` and `dev-kit-client` plugins, the org schema, adapter declarations and the one-command installer.
