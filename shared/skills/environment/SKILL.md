---
name: environment
description: Use when a merged ticket must be checked in a test environment before production, or the user asks whether it is in staging, QA, UAT or another environment (in any language).
argument-hint: "<ticket>"
---

# Environment

Follows the six parts of every stage. One skill for every environment a change is proved in before production: each is its own stage in `org.yaml`, `{ id: <environment id>, skill: dev-kit:environment, status, exit }`, so an org with QA, UAT and staging has three of them, in order, each with its tracker status and gate (G94).

## Entry

- The environment is the stage's id: the argument (`/dev-kit:environment <ticket> <id>`), else the first `dev-kit:environment` stage after the ticket's current tracker status. Read the `environments` entry with that id (G76); if there is none, stop and say to add it with `/dev-kit:onboard org --reconfigure`.
- `dev-kit:tracker` `read` and `dev-kit:git-host` `status`: the ticket passed every earlier stage, and the PR is merged, unless this environment deploys a work branch (`deploy.on` `workflow` or `manual`, with the org's `AGENTS.md` saying branches deploy there). Read how a change reaches this environment (`deploy.on`, `branch`, `name`, `repo`, `path`, `inputs`) and what to watch (`watch`).

## Work

1. Get the change there, by `deploy.on`:
   - `merge`: watch the deploy run on `branch` with `/loop` or the Monitor.
   - `release`: the release that carries the change.
   - `workflow`: `dev-kit:git-host` `deploy` with the workflow `name`, the ref and `inputs`, behind the `deploy` gate; follow the run.
   - `pr`: the environment's deploy config lives in another repo (GitOps). Open a worktree of `repo` with `dev-kit:git-host` `branch`, set the new version or image in `path` (`{repo}` is the changed repo; the version is the merge commit or tag the change's CI built), `open-pr`, and after the user merges it, wait until the environment reports that version (its health or version endpoint, or `dev-kit:observe`). Never apply to a cluster directly.
   - `manual`: tell the user exactly what to run and wait; `none`: ask the user when it is there.
2. Re-run each criterion's proof against this environment (URLs and accounts come from the org's `CLAUDE.local.md`, under the environment's id).
3. Watch health for `watch.minutes` with `dev-kit:observe` for each adapter in `watch.observe`: new errors, error rate, latency against the time before the deploy. No `watch`: say so in the note.

## Exit proof

- Every criterion passes in this environment; no new error or regression during the watch window.

## Gate

- Apply this stage's `exit` from `org.yaml`. On a regression, stop and ask the user: fix forward or revert.

## Where we are

- `dev-kit:tracker` `comment`, naming the environment: deploy run, criteria proved there, health summary. Then "what we learned and where it goes", and one friction idea for anything outside the change that blocked or slowed this stage (`dev-kit:tracker`, Friction ideas).

## Next

- The next stage in `stages`: another environment (`/dev-kit:environment <ticket> <id>`), `/dev-kit:release`, or `/dev-kit:done`.
