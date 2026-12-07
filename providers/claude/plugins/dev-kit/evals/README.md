# Evals (G64, G80)

Run by hand before pushing a change to a skill; they spend plan usage (each case runs 3 times plus a no-plugin baseline), so CI never runs them. Each case builds a fake org in its workspace from `fixtures/orgs/<name>/manifest.yaml` with `fixtures/scaffold.sh`, which needs `--scaffold`: repos with their files, commits and tags, worktrees under `worktrees/<ticket>/<repo>`, the org's tickets in `.tickets/`, and, for every case but the two first-time onboards, `.claude/org.yaml` from `expected.org.yaml`. The eval run passes no `DEVKIT_*` variables, so prompts name the worktrees folder, and the services an offline run lacks (gh, bkt, Trello, Jira, Sentry) are described in the prompt as what they would answer.

```
claude plugin eval providers/claude/plugins/dev-kit --scaffold --allow-tools Bash Write Edit --max-cost-usd 5
claude plugin eval providers/claude/plugins/dev-kit --scaffold --allow-tools Bash Write Edit --case onboard-local --runs 1 --ablation none
```

| Case | Fixture | Proves |
|---|---|---|
| `onboard-own` | own org on GitHub and Trello | onboard writes a valid `org.yaml` with staging, release and the trigger, and the `CLAUDE.md` shim |
| `onboard-client` | client org on Bitbucket and Jira | client mode, handoff stage, merge commits, no release |
| `onboard-local` | minimal org, `local` tracker and git host | `--reconfigure` changes only what was asked; merge still asks |
| `define-local` | the same, with ticket `T-1` | the define stage writes C1..Cn with their proof and a log line |
| `plan-local` | the same, ticket `T-2` | every criterion in the plan, the plan logged, no code written |
| `build-local` | the same, ticket `T-3` | the change lands in the ticket's worktree, the verifier proves C1, it is ticked, nothing committed |
| `review-local` | the same, ticket `T-4` with a review comment in its worktree | the comment is resolved and removed, the change committed, no merge |
| `done-local` | the same, ticket `T-5` merged | its worktree and branch removed without force, `T-4`'s kept, status Done |
| `handoff-client` | client org, ticket `BANK-120` | the draft for the client's tracker carries the PR link, how it was tested and the review status, and nothing is written |
| `staging-own` | own org, a new error after the deploy | the stage stops and asks: fix forward or revert |
| `release-own` | own org with tags `v1.2.0` (api) and `v0.5.0` (web) | api gets minor, web patch, and nothing is triggered |

The prompts carry the grill answers, since an eval has no user. Results go to `evals/results/` (not versioned).
