---
name: wiki
description: Find and save knowledge in the user's wiki ($DEVKIT_WIKI) and private notes ($DEVKIT_NOTES) - where each kind of fact goes, how to search, how to write a note and how to save it. Use before planning or deciding (search first), when a fact, decision or correction worth reusing comes up, and at the end of every stage ("what we learned and where it goes").
---

# Wiki and notes

Two stores, each optional (the variable is empty when the user has none):

| Store | What goes there | Who reads it |
|---|---|---|
| `$DEVKIT_WIKI` | Confirmed knowledge about a business or a client: domain, glossary, decisions and why, people's roles, systems. `$DEVKIT_WIKI_ORG` names the org's folder in it. | The user, agents, and possibly external assistants. |
| `$DEVKIT_NOTES` | Everything else the user says: ideas, drafts, things to confirm, people by name, a watch list. | The user and agents only. |

How to build, run, test and prove a repo is never here: it lives in the repo's `AGENTS.md` and `docs/references/`. How the kit or an org works goes through skill `save-lesson`.

## Search first

- `rg -il '<term>' "$DEVKIT_WIKI" "$DEVKIT_NOTES"`, then read the hits; start from each store's `index.md` when it has one.
- If the work contradicts a note, stop and show the user both versions, with where each came from; never pick one silently.

## Write

- One owner per fact: update the note that already covers it instead of adding a second one; fix the wrong line rather than appending a correction.
- Values that change (versions, counts, prices, statuses) never go in the wiki; link to where they live.
- In the wiki never write secrets, credentials, connection strings, internal hostnames or IPs, personal data or security flaws. Those stay on the machine (the org's `CLAUDE.local.md`).
- Write in the language and style the existing notes use. Frontmatter: `type`, `created`, `sources` (where the fact came from), `verified` (date), and `questions`: the questions the note answers, so a later search finds it.
- Unconfirmed facts go to the notes, marked as to confirm; they move to the wiki when the user confirms them.

## Save

- If the store is a git repo: `git -C "<store>" add <file>` and `git -C "<store>" commit -m "<what and why>"`; never push without the user's OK.
- Otherwise the file on disk is the save. Tell the user in one line what was written and where.
