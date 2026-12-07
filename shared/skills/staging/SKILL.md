---
name: staging
description: Staging stage - after the merge, follow the deploy to the staging environment, prove the criteria there and watch health for the minutes org.yaml gives. Use when a merged ticket must be checked in staging, or the user says "staging", "is it live in staging" (in any language).
---

# Staging

Follows the six parts of every stage. Reads the `environments` entry whose id is `staging` (G76).

## Entry

- `dev-kit:tracker` `read` and `dev-kit:git-host` `status`: the PR is merged. Read how a change reaches staging (`deploy.on`) and what to watch (`watch`).

## Work

1. Wait for the deploy: with `deploy.on: merge`, watch the deploy workflow run on that branch with `/loop` or the Monitor; with `workflow` or `manual`, tell the user what to run.
2. Re-run each criterion's proof against staging (URLs and accounts come from the org's `CLAUDE.local.md`).
3. Watch health for `watch.minutes` with `dev-kit:observe` for each adapter in `watch.observe`: new errors, error rate, latency against the time before the deploy.

## Exit proof

- Every criterion passes in staging; no new error or regression during the watch window.

## Gate

- Apply `exit` from `org.yaml`. On a regression, stop and ask the user: fix forward or revert.

## Where we are

- `dev-kit:tracker` `comment`: deploy run, criteria proved in staging, health summary. Then "what we learned and where it goes".

## Next

- `/dev-kit:release` when the org releases to production, else `/dev-kit:done`.
