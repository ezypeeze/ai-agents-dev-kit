---
name: wiki
description: Find and save knowledge in the user's wiki ($DEVKIT_WIKI) and private notes ($DEVKIT_NOTES), and read the team's own sources (Confluence, Notion) by search, link or id - where each kind of fact goes, how to search, how to write a note and how to save it. Use before planning or deciding (search first), when a fact, decision or correction worth reusing comes up, and at the end of every stage ("what we learned and where it goes").
---

# Wiki and notes

Two stores, each optional (the variable is empty when the user has none):

| Store | What goes there | Who reads it |
|---|---|---|
| `$DEVKIT_WIKI` | Confirmed knowledge about a business or a client: domain, glossary, decisions and why, people's roles, systems. `$DEVKIT_WIKI_ORG` names the org's folder in it. | The user, agents, and possibly external assistants. |
| `$DEVKIT_NOTES` | Everything else the user says: ideas, drafts, things to confirm, people by name, a watch list. | The user and agents only. |

An org may have its own wiki or notes folder, a machine path the installer asks (`install.sh`, then `folders`) and sets in that org's settings, so the variables above always name the right folder (G99, G100). Where a folder lives (local, synced, shared) is the user's choice and responsibility: never question it, only keep the rules below.

- **No wiki or notes set** (the variable is empty) and the user wants one: say it is set by running the install command from the kit's README again and choosing `folders`; until then, keep what must not be lost in the session's answer.
- **No `$DEVKIT_WIKI_ORG` in an org session**: never write at the wiki's root. Offer the folder that carries the org's name, or a new one, and say `/dev-kit:onboard org --reconfigure` records it as `wiki_org`.

How to build, run, test and prove a repo is never here: it lives in the repo's `AGENTS.md` and `docs/references/`. How the kit or an org works goes through skill `save-lesson`.

## Search first

- `rg -il '<term>' "$DEVKIT_WIKI" "$DEVKIT_NOTES"`, then read the hits; start from each store's `index.md` when it has one.
- Then the team's sources: `search` in each one `org.yaml` lists under `knowledge`.
- If the work contradicts a note, stop and show the user both versions, with where each came from; never pick one silently.

## Team sources

The team's own knowledge (a Confluence space, a Notion workspace) is read, never written: what the agent learns goes to the wiki or the notes, with a link to the page. `org.yaml` lists the sources (`knowledge: [{ adapter: confluence }]`). For each, read the org's `<org folder>/.claude/adapters/wiki/<adapter>.md` when it exists, else `adapters/<adapter>.md` in this skill's folder. An adapter has two operations: `search <terms>` and `read <link or id>`; its `.yaml` says which links (`match`, regular expressions) and which ids (`id`) it reads.

A note may point at a page by a link, by `<adapter>:<id>` (`confluence:123456`), or by a bare id:
1. A link: the source whose `match` fits it reads it.
2. `<adapter>:<id>`: that source reads it.
3. A bare id: the source whose `id` fits it, when only one does; else ask the user which one.
4. No source fits, or its server is not connected: say which page could not be read and which adapter or `/mcp` login would read it. Never fetch a private link with a web fetch tool: it fails without the login and sends the address outside.

When you write a reference, write the link, so a person can open it.

## Write

- One owner per fact: update the note that already covers it instead of adding a second one; fix the wrong line rather than appending a correction.
- Values that change (versions, counts, prices, statuses) never go in the wiki; link to where they live.
- In the wiki never write secrets, credentials, connection strings, internal hostnames or IPs, personal data or security flaws. Those stay on the machine (the org's `CLAUDE.local.md`).
- Write in the language and style the existing notes use. Frontmatter: `type`, `created`, `sources` (where the fact came from), `verified` (date), and `questions`: the questions the note answers, so a later search finds it.
- Unconfirmed facts go to the notes, marked as to confirm; they move to the wiki when the user confirms them.

## Save

- If the store is a git repo: `git -C "<store>" add <file>` and `git -C "<store>" commit -m "<what and why>"`; never push without the user's OK.
- Otherwise the file on disk is the save. Tell the user in one line what was written and where.
