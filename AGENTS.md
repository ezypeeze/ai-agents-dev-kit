# ai-agents-dev-kit

A generic Claude Code kit, shipped as a plugin marketplace: global instructions, the `dev-kit` and `dev-kit-client` plugins (stage skills, adapter skills, agents, the guard), templates, Herdr mods and `install.sh`, which sets up a machine and hands each org to the `onboard` skill. The kit holds no org data: each org's config lives in its own folder (G71).

Read `docs/DECISIONS.md` before changing anything, then `docs/PLAN.md` for the current phase.

## Rules for this repo

- Everything here is in English and generic. Never name the user, an org, a client, an employer or a person, and never write a machine path: write "the user", "an org", "a client org", `<org folder>`. `scripts/check.sh` enforces it.
- No CLI of our own. Scripts stay under 500 lines in total, Herdr mods under 400.
- No secrets, credentials, internal hostnames or IPs, personal data or security flaws anywhere in the repo.
- Run `scripts/check.sh` (it runs `gitleaks`) before every commit; the pre-commit hook does.
- When native Claude Code behaviour contradicts the plan, stop and show both.
