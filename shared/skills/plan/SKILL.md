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

1. Slice the work: one slice per repo, or per independent part. For each slice: files, the change, the risks, which criteria it serves, and its interfaces: what it consumes from other slices and what it produces for them (an endpoint and its payload, a function signature, an event, a package version), with exact names. Parallel builders see only their own slice; the interfaces are how they agree.
2. Map every criterion to its proof: the command or check, in which repo, against which environment.
3. Review focus: up to five inputs or conditions no criterion's proof exercises and that are likeliest to break for a real user (an empty list, a slow network, a second tab, a duplicate request, a missing permission), one line each with the behaviour a user would expect. Give each one a test in the slice that owns it, or say why not.
4. Name the one-way doors (contracts, schemas, public APIs, data migrations) and handle them with skill `decide`.
5. Order the slices; mark the ones that can run in parallel builders.
6. Size it: when it spans several repos or many criteria, say the saved workflow fits (`/dev-kit:wide-build`, typed by the user at build time) and what it costs compared with plain subagents.

## Exit proof

- A plan where every criterion has a slice and a proof, every slice its interfaces, a review focus, and no open one-way door.

## Gate

- Present the plan with ExitPlanMode; the user's approval is the gate. Then apply `exit` from `org.yaml`.

## Where we are

- `dev-kit:tracker` `comment`: the plan in short (slices, proofs, decisions). Then "what we learned and where it goes", and one friction idea for anything outside the change that blocked or slowed this stage (`dev-kit:tracker`, Friction ideas).

## Next

- `/dev-kit:build <ticket>`.
