---
name: review
description: Use when the user has read a built ticket's diff, left review comments or asks to address them, or asks for the ticket's PR (in any language).
argument-hint: "<ticket>"
---

# Review

Follows the six parts of every stage. The user reviews before anything is committed (G45).

## Entry

- `dev-kit:tracker` `read` and the build's "where we are" note. Each worktree must hold the uncommitted change.
- Ask the user to read the working-tree diff against the base in the editor and leave comments that start with `DF:` after the language's comment token. Wait for "done".

## Work

1. Show the user the rulings in `$DEVKIT_WORKTREES/<ticket>/progress.md` first, when it exists: decisions taken while building that the user can still undo.
2. Review feedback from a bot, a linter or someone outside the team is checked before it is applied: confirm it against the code and the criteria, apply what is right, and answer what is not with the proof. Find every review comment: `rg -n 'DF:' <worktree>` in each worktree. Resolve each one (change the code, or answer the user when it is a question), then delete the comment. A comment that is wrong or would make the code worse (a bug, a broken criterion, a security hole) is not applied as written: answer it with the proof and a better change, and apply the user's version only when they still want it. Re-run lint and tests and any criterion the change touches.
3. When the plan named spec files, check the diff changes them; a missing update is a finding to fix before the commit. Commit per logical change, by the commit rules of `dev-kit:git-host` (the org's language and template, the repo's history style first); only when the `commit` gate allows and the repo has a `user.email`.
4. `dev-kit:git-host` `open-pr` (it pushes the branch). Title and body follow the PR rules of `dev-kit:git-host` (language, template); the body lists the criteria and their proof.
5. `dev-kit:git-host` `status` until CI finishes. On GitHub, suggest the user types `/steward` to handle CI, conflicts and comments; it never merges.
6. When the PR is the org's own (not a client's), ask the user to merge: `dev-kit:git-host` `merge`, behind the `merge` gate.

## Exit proof

- No review comment left (`rg` finds none); the PR URL; CI green.

## Gate

- `merge` is always ask. Then apply `exit` from `org.yaml`.

## Where we are

- `dev-kit:tracker` `comment`: the PR link, the review comments resolved, CI state. Then "what we learned and where it goes", and one friction idea for anything outside the change that blocked or slowed this stage (`dev-kit:tracker`, Friction ideas).

## Next

- Client orgs: `/dev-kit:handoff`. Otherwise the next stage in `stages`, such as `/dev-kit:environment <ticket> <id>` for the first test environment or `/dev-kit:release`. Otherwise `/dev-kit:done`.
