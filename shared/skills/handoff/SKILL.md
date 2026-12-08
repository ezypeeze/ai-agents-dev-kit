---
name: handoff
description: Handoff stage for client orgs - hand the PR and the ticket to the client team the way the user would, with every write to the client's tracker behind the user's OK. Use when a client ticket's PR is ready for the client's review, or the user says "handoff", "pass it to the team" (in any language).
---

# Handoff

Follows the six parts of every stage. Only for orgs with `client: true`: the tracker and the merge belong to the client (G42).

## Entry

- `dev-kit:tracker` `read` and `dev-kit:git-host` `status`: the PR exists and CI is green. The local ticket file holds the criteria and their proof.

## Work

1. Draft what the user would write on the client's tracker: a short summary, the PR link, how it was tested. Show it to the user.
2. With the user's OK, `dev-kit:tracker` `comment` on the client's tracker and `move` the issue to the review status the client uses (the `status` of this stage in `org.yaml`). The `tracker_write` gate asks for each write.
3. Add the client team's reviewers to the PR only if the org's `AGENTS.md` or `CLAUDE.local.md` names them.

## Exit proof

- The client's issue shows the PR link and the review status; the PR has its reviewers.

## Gate

- Every write to the client's tracker is ask. Then apply `exit` from `org.yaml`.

## Where we are

- The local ticket file (`<org folder>/.tickets/<KEY>.md`): what was handed over and when. Then "what we learned and where it goes", and one friction idea for anything outside the change that blocked or slowed this stage (`dev-kit:tracker`, Friction ideas).

## Next

- `/dev-kit:done` once the client merges; until then the ticket waits on the client.
