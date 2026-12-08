---
name: define
description: Define stage of a ticket - turn a ticket into a clear problem, scope and acceptance criteria (C1..Cn) the user agrees with. Use when a ticket starts, when the user says "define", "new ticket", "what should this do", or when a ticket has no criteria yet.
---

# Define

The first stage of the org's flow (`stages` in `$DEVKIT_ORG_CONFIG`). Every stage follows the same six parts.

## Entry

- Read the ticket with `dev-kit:tracker` `read`. If there is no ticket and the user wants one, `create` it in the right place (on a client tracker only with the user's OK).
- Search `$DEVKIT_WIKI` and `$DEVKIT_NOTES` for the topic before asking anything. If the ticket contradicts a note, stop and show the user both.

## Work

1. Restate the problem in two or three sentences: who has it, what they see today, what they should see.
2. Read the code it touches (an Explore subagent when it spans repos) so every question is grounded.
3. Grill the user, one question at a time, only where the answer changes the outcome; recommended option first, each option with its pros, cons and an example. Decide the details yourself as the expert.
4. Write the acceptance criteria as C1..Cn: each observable, each with how it will be proved (a command, a screen, a query) and each able to fail.
5. Note what is out of scope and the open questions.
6. Write it into the ticket with the org's ticket template and in its `language.tickets` (rules in `dev-kit:tracker`), even when the conversation is in another language.

## Exit proof

- The ticket holds the problem, the out-of-scope list and C1..Cn, each with its proof method. In client mode the criteria are read from the issue and copied to the local ticket file.

## Gate

- Apply this stage's `exit` gate from `org.yaml`: on `go`, `move` the ticket to the next stage and report; on `ask`, show the criteria and wait for the user's yes.

## Where we are

- `dev-kit:tracker` `comment`: what was decided, the criteria, the open questions. Then "what we learned and where it goes", and one friction idea for anything outside the change that blocked or slowed this stage (`dev-kit:tracker`, Friction ideas) (skill `wiki` for business facts, the repo's `AGENTS.md` for how-to).

## Next

- Propose the next stage from `stages` (usually `/dev-kit:plan <ticket>`).
