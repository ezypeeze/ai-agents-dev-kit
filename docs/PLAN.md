# Build plan

Decisions are in `DECISIONS.md`. Estimate: about 26 hours. Each phase ends with a branch and a PR to `main` (G84), a clean `scripts/check.sh` (which runs `gitleaks`), a `CHANGELOG.md` entry when the user would notice the change, and this file updated.

## Layout target

```
ai-agents-dev-kit/                    generic only: no org data, names or machine paths (G71, G82)
  AGENTS.md  CLAUDE.md                this repo's rules; CLAUDE.md is the @AGENTS.md shim (G59)
  .claude-plugin/marketplace.json     dev-kit, dev-kit-client (G52, G71)
  .github/workflows/pr-checker.yml    one cheap CI job (G67, G92): check.sh, plugin validate, guard and install tests
  .github/workflows/release.yml       release-please: release PR, semver tag, GitHub release (G92)
  .github/scripts/  .github/renovate.json + workflows/renovate.yml CI tests (own budget); pins kept current (G83, G93)
  README.md                           what it is, the one-command install, updates, layout
  .githooks/pre-commit                runs scripts/check.sh --staged
  install.sh                          the one command: machine, kit, orgs via onboard, tokens, apply (G72, G78)
  scripts/check.sh                    shellcheck, budgets, parse, schema, symlinks, names/paths/secrets (G67, G82)
  CHANGELOG.md                        dated, [install] marks (G66)
  shared/                             provider-neutral (G58)
    global/AGENTS.md                  -> ~/.claude/CLAUDE.md (under 80 lines, G48, G59)
    schema/org.schema.json            strict, schema: 1, x- extras (G81)
    skills/<stage>/SKILL.md           define, plan, build, review, handoff, environment, release, done (G75, G94)
    skills/tracker|git-host|observe/  contract + adapters/<name>.md and <name>.yaml (G73, G74)
    skills/onboard/                   org, project, repo scopes (G70, G77)
    skills/<other>/                   brainstorm, wiki, tidy, comments, decide, dependencies, design-fixes,
                                      dotnet-conventions, security-rules, save-lesson
    agents/*.md                       verifier, architect, builder (G30, G60)
  providers/claude/                   Claude Code only (G58)
    plugins/dev-kit/                  skills/ agents/ -> symlinks into shared/; hooks/ (guard, changelog line);
                                      evals/ with fixtures/orgs/ (G64, G80); workflows/ (G55)
    plugins/dev-kit-client/           client rules (G42, G47)
    settings/user.json                deny/ask rules merged into ~/.claude/settings.json
  templates/org/  templates/project/  what onboard starts from: AGENTS.md, org.yaml, .gitignore (G79)
  templates/local.md                  ~/.config/ai-agents-dev-kit/local.md on first run (G48)
  herdr/                              optional mods (under 400 lines, G25)
  docs/DECISIONS.md  docs/PLAN.md  docs/contracts/{tracker,git-host,stage}.md
```

Each org's own files live in its folder, never here (G71): `AGENTS.md`, `CLAUDE.md`, `.mcp.json`, `.claude/{org.yaml, settings.json, skills/, agents/}`, `CLAUDE.local.md`, all in the org folder's own small git repo (G79).

Check every layout choice against the Claude Code docs while building it: plugin manifest fields, skill namespacing (`dev-kit:plan`), how `ask` rules behave in auto mode, and how symlinks reach the plugin cache (G58). If a doc contradicts this plan, stop and show both.

**K0 to K5 are proven in a sandbox `HOME`** (`HOME=<scratch> CLAUDE_CONFIG_DIR=<scratch>/.claude`), never against the user's real `~/.claude`, which the old system still drives until the cutover in K6.

## Phases

| # | Phase | Delivers | Done when | Hours |
|---|---|---|---|---|
| K0 | Skeleton | The layout above with empty plugins; marketplace; templates; the org schema and the two contracts; `install.sh` in the G72 flow (tools check with install commands; marketplace, `dev-kit`, global link, user settings; orgs asked with candidate folders; `claude "/dev-kit:onboard org"` per org, then schema check, hidden tokens, apply: shims, generated ask rules (G73), env, `dev-kit-client` when `client: true`; managed list, prune, `--check`, `--uninstall`); `scripts/check.sh` and the pre-commit hook; the CI workflow and `renovate.json`; `CHANGELOG.md`; English global `AGENTS.md` under 80 lines; the repo name-free with one clean commit (G71) | In the sandbox `HOME`: `install.sh` run twice changes nothing, and the second time asks only the one "add or reconfigure?" question, whose default is no; `--check` after a manual change reports exactly that change; `--uninstall` leaves the sandbox as it was; an org whose `org.yaml` fails the schema is not applied. A symlinked `shared/` skill loads through `--plugin-dir` (G58). `scripts/check.sh` passes, and fails on a planted name, a planted home path and a broken `org.yaml` | 4 |
| K1 | Safety | Global `deny`/`ask` rules, the adapters' permission patterns for the generated ask rules, the guard hook (under 80 lines; it also refuses a commit when the repo has no `user.email`, so git never makes one up from the machine) | The G31 safety checks pass in a scratch repo; `install.sh --check` finds no `ask` gate without a rule | 2 |
| K2 | Core skills and agents | The stage contract (`docs/contracts/stage.md`) and the eight stage skills, `wiki`, `tidy`, `brainstorm`, the carried skills translated, the three subagents, the changelog hook line (G66), the three fake org fixtures and their evals (G80) | A dry ticket goes define → plan → build → review on the `local` fixture, with the builder working in a worktree and the verifier ticking criteria; `claude plugin eval` passes for every stage skill | 6 |
| K3 | Adapters and onboard | `tracker` (`jira`, `trello`, `local`), `git-host` (`github`, `bitbucket`, `local`), `observe` (the services in use), each with its declaration (G74); `onboard` for org, project and repo (G77), the repo scope taking over `repo-context`; the generic `dev-kit-client` plugin | The onboard evals pass on the three fixtures; onboard on a copy of each real org folder produces an `org.yaml` that matches its draft in `~/.config/ai-agents-dev-kit/drafts/orgs/` (compared by hand); a Trello card is read, moved, commented and a criterion ticked; a Jira issue is read and its client-mode note written to `.tickets/` | 5 |
| K4 | Repo knowledge | The old repo profiles folded into each repo's `docs/references` through onboard's repo scope (own org: add the `CLAUDE.md` shim where missing, in a PR per repo or the next ticket's PR; client orgs: local-only) | Every own-org repo's references cover setup, run, test, prove and pitfalls | 2.5 |
| K5 | Herdr | Optional mods for G8/G25 | Spaces per org, agents per space, other orgs at the bottom, tab names and icons | 3 |
| K6 | Dry run and cutover | G31 dry run, then the cutover checklist below; first real `install.sh` run | Checklist done; the ticket that was in build continues in the new kit | 3.5 |

## Status

K0 done on 2026-12-07, proven in a sandbox `HOME`: run twice changes nothing; a renamed item is pruned and re-applied; `--check` after removing one ask rule reports exactly that rule and exits 1; an org with an invalid `org.yaml` is not applied and its errors are shown; `--uninstall` restores the sandbox (the org's `.git` and `local.md` are kept on purpose); the generated ask rules match gates × adapters; the org's git repo tracks only its config. `comments`, reached through the `skills` → `shared/skills` link, is in the inventory of `claude --plugin-dir … plugin details dev-kit`. `scripts/check.sh` passes, and fails on a planted name, a planted home path and an invalid `org.yaml`.

K1 done on 2026-12-07: the guard passes 16 cases in a scratch repo (secret reads, `.env.example` and worktree copies allowed, commit with no identity, with a review comment or a leak, push and `bkt` merge with a review comment, push after it is resolved); the plugin inventory lists the hook; `install.sh` applies the global rules and warns on an `ask` gate with no rule, in apply and in `--check`. The real permission prompts (`gh pr merge` asks, `.env` read refused) are checked in the K6 dry run, since they need a live session.

K2 and K3 done on 2026-12-07 (G86): 23 skills, 3 agents and 2 hooks load in `dev-kit` (about 1,900 tokens always on); `dev-kit-client` loads its rules hook; the changelog hook prints one line only for a newer `[install]` entry; the evals `onboard-local` and `define-local` pass. Left from K3 for a live session: the Trello card and Jira issue checks, which need the real MCP servers (K6 dry run). K4 and K5 followed later the same day.

After K3 on 2026-12-07: an eval for every stage skill (G87) and the `/dev-kit:wide-build` workflow (G88); the 11 evals passed once each in the final proof pass after the fixes of G90 (about $2); the workflow has not run yet (`plugin details` has no workflow section, so its loading is proved by typing `/dev-kit:wide-build`).

K4 done on 2026-12-07: every own-org repo has a `docs/references/NN-how-to-prove.md`, each merged in its own PR; client-org repos got it local-only, ignored by git. Commands marked `(unverified)` in those files are run in the final proof pass.

K5 done on 2026-12-07 (G89): the `dev-kit-orgs` sidebar mod and the `Dev kit` layout, linked by `install.sh` after one question; `scripts/check.sh` and Herdr's own mod check pass. Seeing it live with real orgs and agents is in the final proof pass.

Proven on 2026-12-08 (G92): install from the GitHub marketplace, with links dereferenced into the cache (G52, G58), and the one-command bootstrap in a sandbox. Not proven yet: the interactive onboard handoff (G78) on a real org. Script budget: 481 of 500 lines used.

### Where it can still fail

Found by reading the onboard path end to end on 2026-12-08. Fixed then: an `org.yaml` a new release no longer accepts reopens onboard as `--reconfigure`; a missing `check-jsonschema` is named instead of every org silently staying unapplied; a stage with no tracker `status` (the tracker MCP connects only in the next session) is left open and asked at the first move. Still open, to watch in K6:

1. **Onboard is judgement, not code.** The evals prove the file shapes on three fixtures; a large real org (many repos, projects inside projects, mixed hosts) is the real test. `install.sh` validates the result, so a wrong file is refused, but a valid file with a wrong flow is not.
2. **MCP lookups need the web.** Onboard looks up each vendor's server live; offline, it should write the rest and leave `.mcp.json` open.
3. **Writes under `.claude/` ask for permission** and auto mode may refuse them (seen in the evals): onboard needs the user at the keyboard, which `install.sh` already assumes.
4. **A moved org folder** leaves a stale entry in the state file: the org is reported as not onboarded until it is removed and added again.
5. **A release that needs `install.sh` but is not scoped `install`** gives no session-start line; `install.sh --check` still finds the drift.
6. **A private fork of the kit** needs git credentials for `claude plugin marketplace add`; the public repo does not.

## Cutover checklist (K6)

Re-check each item before switching off.

1. A ticket note for every ticket with local state in the previous system (G4).
2. Remove the previous system's hooks and allow rules from `~/.claude/settings.json`. Back up the file first.
3. Unload the previous system's background job.
4. Replace the previous system's links in `~/.claude/skills/` and `~/.claude/agents/` with the kit's install.
5. Remove the previous system's Herdr mods and layouts, then install the kit's mods.
6. Run `install.sh` for each org: onboard writes the org's files from its draft, `install.sh` backs up the replaced `AGENTS.md`, `CLAUDE.md`, `.mcp.json` and `.claude/` files (G65), applies, and offers the org-folder git repo (G79). Anything sensitive goes in `CLAUDE.local.md`. Then delete the drafts.
7. Check that no old path is left in the previous system's files (the folder move was done, G69).
8. Archive the previous system read-only (keep it on disk as the reference).
