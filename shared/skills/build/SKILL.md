---
name: build
description: Build stage of a ticket - implement the approved plan in the ticket's worktrees with builder subagents, verify every criterion with proof, and leave the change uncommitted for the user's review. Use when the user says "build", "implement", or after a plan is approved (in any language).
---

# Build

Follows the six parts of every stage. Builders never commit: the user reviews the working tree first (G45).

## Entry

- `dev-kit:tracker` `read`: the ticket needs criteria and an approved plan (in its comments or the local ticket file). If not, stop and propose `/dev-kit:plan`.
- For each repo in the plan, create the worktree with `dev-kit:git-host` `branch` (absolute path under `$DEVKIT_WORKTREES/<ticket>/<repo>`). Copy the base checkout's gitignored `.env*` files into it with `cp` (never print them).
- Write a completion condition the user can paste as `/goal …` for an unattended build: every criterion proved, lint and tests green, nothing committed, a turn limit. Only the user types `/goal`.

## Work

1. Run one `builder` subagent per slice, even a one-line slice, in parallel where the plan allows, each with the absolute worktree path, its slice, the criteria it serves and the repo's commands from `AGENTS.md`.
2. When builders return, read their diffs. Fix what is wrong at the root cause; never weaken a test or a control to pass.
3. Run `/simplify`, then `/code-review high --fix`; add `/security-review` when the ticket touches a trust boundary (HTTP, auth, uploads, queues, webhooks, secrets).
4. Always run the `verifier` subagent, however small the change: tests you or a builder ran are not the proof. It proves each criterion with a check that could fail and reports pass or fail with the evidence.

Wide tickets (the plan spans several repos or many criteria): when the user types `/dev-kit:wide-build`, pass it `args` from the approved plan, `{ticket, criteria: [{id, text, proof}], slices: [{repo, worktree, change, criteria: [ids]}]}` with absolute worktree paths. It runs steps 1, 2 and 4 for every slice; read its result, then do step 3 yourself. Never start it unasked: it costs far more tokens than subagents (G55).

## Exit proof

- Every criterion passes with evidence; lint and tests green in each repo; `git status` shows the change uncommitted in each worktree.

## Gate

- Apply `exit` from `org.yaml`. On a failed criterion, loop back to work; after two failed rounds, stop and ask the user.

## Where we are

- `dev-kit:tracker` `tick` each criterion with its proof, then `comment`: what changed per repo, what was verified, what is left. Then "what we learned and where it goes".

## Next

- `/dev-kit:review <ticket>`: the user reads the working-tree diff against the base and leaves review comments.
