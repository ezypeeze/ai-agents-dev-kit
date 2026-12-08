---
name: release
description: Release stage - list what is merged since the last release per repo, suggest the semver bump from conventional commits, trigger the release with the user's yes per repo, and watch production. Use when the user says "release", "ship to production", or when tickets wait for production (in any language).
---

# Release

Follows the six parts of every stage. Reads `release` and the `production` environment from `org.yaml` (G44, G76).

## Entry

- `dev-kit:tracker` `read` for every ticket waiting for production. For each repo: `git fetch --tags`, the last semver tag on the base and the commits since (`git log <tag>..origin/<base> --oneline`).

## Work

1. Per repo, list the merged changes, the tickets they close, and any criterion accepted but not yet proved in a test environment.
2. Suggest the bump with `bump: conventional`: a `!` or `BREAKING CHANGE` is major, a `feat` minor, anything else patch. Packages are listed apart and released only when an app needs them, with the bump the user chooses.
3. The user says yes per repo. Then `dev-kit:git-host` `release` with the bump; the `release` gate's ask rule is the confirmation, so never ask the user to type a version.
4. Follow the release run, then watch production with `dev-kit:observe` for the environment's `watch.minutes`.

## Exit proof

- A new tag per released repo, the release run green, no regression during the watch.

## Gate

- `release` is ask (the permission prompt). Then apply `exit` from `org.yaml`.

## Where we are

- `dev-kit:tracker` `comment` on each released ticket: the version and the health summary; `move` them on. Then "what we learned and where it goes", and one friction idea for anything outside the change that blocked or slowed this stage (`dev-kit:tracker`, Friction ideas).

## Next

- `/dev-kit:done` for each released ticket.
