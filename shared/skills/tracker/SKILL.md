---
name: tracker
description: Read and write the org's tickets through one contract - read, move, comment, tick a criterion, create - whatever the tracker is (Jira, Trello, local files, or an adapter the org adds). Stage skills call it by operation. Use whenever a ticket is read or written, or the user names a ticket key or card.
---

# Tracker

The contract is fixed; the adapter is the org's. Never call a tracker's tools or API any other way.

`$DEVKIT_ORG_CONFIG` is the org's `org.yaml`; when it is unset, use `.claude/org.yaml` in the session's folder or the nearest folder above it. With none, say so in one line, propose `/dev-kit:onboard org`, and stop: never guess a tracker, a host or a gate.

1. Read the adapter: `yq '.tracker' "$DEVKIT_ORG_CONFIG"` (`adapter`, and optionally `server`, `boards`, `ideas`), plus `client` and the stages' `status` names.
2. Read the org's own `<org folder>/.claude/adapters/tracker/<adapter>.md` when it exists, else `adapters/<adapter>.md` in this skill's folder (G98), and follow its recipe for the operation. The org folder is two levels above `$DEVKIT_ORG_CONFIG`. A ticket keeps its criteria where `tracker.criteria` says, else under the ticket template's heading.

| Operation | Input | Output |
|---|---|---|
| `read` | ticket key | title, description, criteria C1..Cn with their state, comments newest first, links (parent, child, "Needed by", "Waits for"), current stage |
| `move` | ticket key, stage id | the new status: the stage's `status` in `org.yaml`; read the allowed transitions first, never guess a name. No `status` for the stage: show the transitions, ask, and suggest `/dev-kit:onboard org --reconfigure` |
| `comment` | ticket key, text | where it was written |
| `tick` | ticket key, criterion id, proof | the criterion's new state; the proof is a command, output or link that could have failed, with secrets, tokens, auth headers, cookies and personal data written as `<REDACTED>` |
| `create` | title, description, list or type, optional parent | the new key; findings outside a ticket go to `ideas`; the text names behaviour, not file paths or line numbers |

## Writing

- No secret, token, auth header, cookie or personal data in any text written to a ticket: write `<REDACTED>`.
- Every text written to a ticket (title, description, criteria, comments, the local ticket file) is in `language.tickets` of `org.yaml` (a BCP 47 tag; missing means `en`), whatever language the session speaks.
- `create`, and define when it fills a ticket, follow the org's ticket template: `<org folder>/.claude/templates/ticket.md`, else `templates/ticket.md` in this skill's folder. On a client's tracker follow the format its issues already use.

## Client mode

When `client: true` the tracker belongs to the client (G42):

- `read` works as above.
- `comment` and `tick` go to the local ticket file `<org folder>/.tickets/<KEY>.md` (format in `adapters/local.md`), never to the client's tracker.
- `move`, `create`, and a comment the user explicitly asks for, write to the client's tracker only after showing the user the exact text and getting a yes.

## Friction ideas

What made a stage slow or unprovable, said once so the flow gets better in any org (B18). Only from evidence in this ticket: a command that failed for a reason outside the change, a step left unproven, a workaround. Never a guess, never style.

- One line: `- [proposed] Friction: <what blocked> — <the smallest fix> — <what it unblocks> (<ticket>, <date>)`.
- Where: `ideas` from `org.yaml` (a list or board in an own org, through `create`); in client mode, or with no `ideas`, the local file `<org folder>/.claude/ideas.md`. A client's ideas are proposals the user takes to the team, never our PRs.
- Before adding, read the list: skip what is already there; never repeat a `[declined]` one unless its cause changed, and then say what changed. The user changes the state (`[accepted]`, `[declined]`); nothing reminds them.

## Gates

Writes follow the `tracker_write` gate of `org.yaml`; when it is `ask`, the adapter's write tools are ask rules (G73), so the permission prompt is the confirmation. Never paste a token or key into a command.
