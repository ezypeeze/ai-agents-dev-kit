# ai-agents-dev-kit

A generic kit that turns an AI coding agent into a ticket-driven development workflow for any number of orgs: your own business, client work, or both. It has no CLI of its own and no org data in the repo.

> **Supported agents:** Claude Code only, for now. The kit is meant for any agent: the stage skills, adapters, templates and org files are agent-neutral, and everything specific to one agent lives under `providers/<agent>/`. For Claude Code it ships as a plugin marketplace plus one installer.

- **Stage skills**: `define`, `plan`, `build`, `review`, `handoff`, `environment`, `release` and `done`, each with an entry check, an exit proof and a gate. `environment` is one stage per environment a change is proved in before production (staging, QA, UAT, as many as the org has).
- **Other skills**: `brainstorm` (no code), `decide` (one-way doors), `debug` (cause before fix), `tidy`, `save-lesson`, `wiki`, `repo-context`, `onboard`, and conventions loaded by topic (`comments`, `dependencies`, `design-fixes`, `security-rules`, `dotnet-conventions`).
- **Adapters**: one contract per kind of tool, so stage skills never name the tool. Trackers: Jira, Trello or local files. Git hosts: GitHub, Bitbucket or a local repo. Observability: Sentry, Grafana or Cloudflare.
- **Agents**: `builder`, which works in a ticket's worktree and never commits; `verifier`, which proves each acceptance criterion with a check that could fail; `architect`, for one-way doors.
- **Safety**: a guard hook and global `deny` and `ask` rules. Secret files are never printed, a review comment blocks commit, push and merge, and every merge asks you first.
- **Onboard**: discovers an org's repos, hosts, trackers and services, asks you about the flow and the gates, and writes the org's files: `org.yaml`, `AGENTS.md`, `.mcp.json`, and templates for tickets, PRs and commits, each in its own language.

## Install

You need Claude Code, `git`, `jq` and `yq`. The installer offers to install `gitleaks` and `check-jsonschema` when they are missing. It runs on macOS and Linux.

```sh
bash -c "$(curl -fsSL https://raw.githubusercontent.com/OWNER/ai-agents-dev-kit/main/install.sh)"
```

`OWNER` is the GitHub owner of this repository. The command adds the marketplace to Claude Code and runs the installer from the copy Claude Code keeps updated. The installer then:

1. checks your tools;
2. enables the `dev-kit` plugin and links the global rules;
3. asks which folders are your orgs;
4. opens Claude in each org folder on `/dev-kit:onboard org`;
5. asks in the terminal, with hidden input, for any token a local MCP server needs;
6. applies everything.

Run it again at any time. It only applies what is missing, and `--check` reports what would change. `--uninstall` removes everything it created and restores the files it replaced.

## Updates

Releases follow [semver](https://semver.org) and are listed in [CHANGELOG.md](CHANGELOG.md). With auto-update on, which the installer turns on, Claude Code picks up a new release at your next session. When a release changes something the installer applies, its changelog entry is marked `install`. One line at session start then tells you to run the installer again.

## Use

Start a session in an org folder and name a stage: `/dev-kit:define DOM-12`, `/dev-kit:build DOM-12`, and so on. Each stage ends by proposing the next one. `/dev-kit:wide-build` runs a ticket that spans several repos as a workflow. It costs more tokens, so only you start it.

## Repository layout

| Path | What it holds |
|---|---|
| `shared/` | Content that is not tied to one AI provider: skills, agents, the `org.yaml` schema, the global and client rules |
| `providers/claude/` | Claude Code plugins (`dev-kit`, `dev-kit-client`), hooks, evals and user settings |
| `templates/` | What onboard starts an org or a project from |
| `herdr/` | Optional mods for the Herdr terminal |
| `docs/` | Decisions (`DECISIONS.md`), the build plan, and the tracker, git-host and stage contracts |
| `install.sh`, `scripts/check.sh` | The installer, and the checks run by the pre-commit hook and CI |

## Develop

- Read [`AGENTS.md`](AGENTS.md) and [`docs/DECISIONS.md`](docs/DECISIONS.md) first.
- Work on a branch from `develop` and open a PR to `develop`; `main` only takes `develop` at a release. Both are protected, and the `check` job must pass: gitleaks, actionlint, `scripts/check.sh`, `claude plugin validate --strict`, and the guard, installer and workflow tests.
- Changing a skill, an agent or a workflow: [`docs/SKILLS.md`](docs/SKILLS.md).
- Use [Conventional Commits](https://www.conventionalcommits.org). Scope a change that needs the installer to run again as `install`, for example `feat(install): …`.
- Releases are cut by release-please. It keeps a release PR open with the next version and the changelog. Merging that PR tags the release.
- To test a plugin change before you push it, run `claude --plugin-dir providers/claude/plugins/dev-kit`. To run the evals, see [`providers/claude/plugins/dev-kit/evals/README.md`](providers/claude/plugins/dev-kit/evals/README.md); they cost plan usage, so they never run in CI.
