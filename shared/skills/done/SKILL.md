---
name: done
description: Done stage - close a ticket - confirm it is merged or released, remove its worktrees, write the final note and file what was learned. Use when a ticket is finished, merged by the client, or the user says "done", "close it" (in any language).
---

# Done

Follows the six parts of every stage.

## Entry

- `dev-kit:tracker` `read` and `dev-kit:git-host` `status`: the PR is merged (and released when the org releases). If not, say what is missing and stop.

## Work

1. For each repo: if `git -C <worktree> status --porcelain` is empty, `git -C <base checkout> worktree remove <worktree>` and delete the merged local branch; if not empty, stop and show the user what is left.
2. Remove the ticket's folder under `$DEVKIT_WORKTREES` once its worktrees are gone, with the build ledger and diff files in it (their rulings are already in the tracker note).
3. Collect what the ticket taught (decisions, pitfalls, how-to) and file each in its one owner: skill `wiki` for business facts, the repo's `AGENTS.md` or `docs/references/` for how to build and prove, skill `save-lesson` for how the kit or the org works.

## Exit proof

- No worktree left for the ticket (`git worktree list`); the ticket in its final status.

## Gate

- Apply `exit` from `org.yaml`.

## Where we are

- `dev-kit:tracker` `move` to the done status and `comment` a closing note: what shipped, where the learnings went. Tell the user once how many friction ideas this ticket added and where; no question, no reminder.

## Next

- Nothing for this ticket; propose the next one from the org's tracker if the user asks.
