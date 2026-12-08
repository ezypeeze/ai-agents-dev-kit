---
name: environment
description: Environment stage of a merged ticket - follow the deploy to one test environment (staging, QA, UAT or any other the org lists), prove the criteria there and watch its health. Use when a merged ticket must be checked in an environment before production, or the user asks "is it in staging", "check it in QA" (in any language).
---

# Environment

Follows the six parts of every stage. One skill for every environment a change is proved in before production: each is its own stage in `org.yaml`, `{ id: <environment id>, skill: dev-kit:environment, status, exit }`, so an org with QA, UAT and staging has three of them, in order, each with its tracker status and gate (G94).

## Entry

- The environment is the stage's id: the argument (`/dev-kit:environment <ticket> <id>`), else the first `dev-kit:environment` stage after the ticket's current tracker status. Read the `environments` entry with that id (G76); if there is none, stop and say to add it with `/dev-kit:onboard org --reconfigure`.
- `dev-kit:tracker` `read` and `dev-kit:git-host` `status`: the PR is merged, and the ticket passed every earlier stage. Read how a change reaches this environment (`deploy.on`, `branch`, `name`) and what to watch (`watch`).

## Work

1. Wait for the deploy: with `deploy.on: merge`, watch the deploy run on `branch` with `/loop` or the Monitor; with `release`, the release that carries the change; with `workflow` or `manual`, tell the user what to run (`name`) and wait; with `none`, ask the user when it is there.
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
