---
name: plan
description: Plan stage of a ticket - a step-by-step plan per repo that maps every acceptance criterion to the change and the proof, approved by the user in plan mode. Use after define, when the user says "plan", "how will we do this", or before building a ticket with more than one change.
---

# Plan

Follows the six parts of every stage. Native plan mode is this stage's ask gate: stay read-only until the user approves the plan (G55).

## Entry

- `dev-kit:tracker` `read`: the ticket needs C1..Cn. If it has none, stop and propose `/dev-kit:define`.
- Read each repo's `AGENTS.md` and `docs/references/` (how to run, test and prove), then the files the change touches.

## Work

1. Slice the work: one slice per repo, or per independent part. For each slice: files, the change, the risks, and which criteria it serves.
2. Map every criterion to its proof: the command or check, in which repo, against which environment.
3. Name the one-way doors (contracts, schemas, public APIs, data migrations) and handle them with skill `decide`.
4. Order the slices; mark the ones that can run in parallel builders.
5. Size it: when it spans several repos or many criteria, say the saved workflow fits (`/dev-kit:wide-build`, typed by the user at build time) and what it costs compared with plain subagents.

## Exit proof

- A plan where every criterion has a slice and a proof, with no open one-way door.

## Gate

- Present the plan with ExitPlanMode; the user's approval is the gate. Then apply `exit` from `org.yaml`.

## Where we are

- `dev-kit:tracker` `comment`: the plan in short (slices, proofs, decisions). Then "what we learned and where it goes".

## Next

- `/dev-kit:build <ticket>`.
