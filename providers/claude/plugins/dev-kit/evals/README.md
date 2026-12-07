# Evals (G64, G80)

Run by hand before pushing a change to a skill; they spend plan usage (each case runs 3 times plus a no-plugin baseline), so CI never runs them. Each case builds a fake org in its workspace from `fixtures/orgs/<name>/manifest.yaml` with `fixtures/scaffold.sh`, which needs `--scaffold`.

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

The prompts carry the grill answers, since an eval has no user. Results go to `evals/results/` (not versioned).
