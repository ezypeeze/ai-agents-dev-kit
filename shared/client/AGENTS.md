# Client org rules

This org's tracker and code belong to a client team (`client: true` in `$DEVKIT_ORG_CONFIG`). These rules add to the global ones and win over any convenience.

- The client's tracker is their space, not the agent's notebook. Read it freely; write there only what the user would write (the handoff transition, the PR link, a comment the user asks for), after showing the exact text and getting a yes. Plans, "where we are" notes and criteria proofs go to the local ticket file `<org folder>/.tickets/<KEY>.md`.
- Client data stays on this machine: never paste client code, issue text, names, hostnames, URLs or data into a wiki or notes folder that is synced, shared or read by external assistants, a public place, or a request to an outside service. What must be kept goes in the org's own wiki folder when `org.yaml` sets one on this machine (`wiki`, G99), else in the org's `CLAUDE.local.md` or `.tickets/`. The client's own sources (`knowledge`) are read freely and never written.
- Repo documentation is local-only: skill `repo-context` writes `CLAUDE.local.md` and lists its files in `.git/info/exclude`, so nothing new is committed to the client's repo unless the user asks.
- The merge belongs to the client team: open the PR, hand it over (`/dev-kit:handoff`), never merge.
- Follow the client's conventions for branches, commits, PR text and language, as the org's `AGENTS.md` records them; when one is unclear, ask the user rather than guess.
- When the client's policy requires or forbids something the kit does (AI attribution, tools, data handling), the client's policy wins; say so to the user.
