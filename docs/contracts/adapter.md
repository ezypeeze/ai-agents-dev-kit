# Adding an adapter (G74, G98)

An adapter connects one contract (tracker, git host, observability, knowledge source) to one tool: GitLab, Azure Repos, Linear, Jira Data Center, Argo CD, Datadog, a Confluence Data Center site, and so on. Stage skills never name the tool. They ask the contract's skill for an operation, and the skill follows the adapter's recipe. A new tool is a new adapter: no skill, script or guard changes.

## Where it goes

| | Path | When |
|---|---|---|
| Org adapter | `<org folder>/.claude/adapters/<type>/<name>.md` and `.yaml` | First choice: only this org uses it, or it is not yet proven. Versioned with the org's config (G79). |
| Kit adapter | `shared/skills/<type>/adapters/<name>.md` and `.yaml` | When it is generic and worth sharing: a PR to the kit (`docs/SKILLS.md`). |

`<type>` is `tracker`, `git-host`, `observe` or `wiki` (a knowledge source). The org's adapter wins over the kit's adapter of the same name. `org.yaml` names it like any other adapter: `git: { adapter: gitlab }`, `tracker: { adapter: linear }`, `observe: [{ adapter: argocd }]`, `knowledge: [{ adapter: confluence }]`. `install.sh` refuses an org whose adapter is missing.

## The two files

**`<name>.md`: the recipe.** It has one table with a row per operation of the contract:
- tracker: `read`, `move`, `comment`, `tick`, `create` (`tracker.md`);
- git host: `branch`, `open-pr`, `status`, `comments`, `merge`, `deploy`, `release` (`git-host.md`);
- observe: the signals of its report (`shared/skills/observe/SKILL.md`).
- knowledge source: `search` and `read` (`shared/skills/wiki/SKILL.md`), read-only. Its `.yaml` adds `match`, the links it reads as regular expressions, and `id`, the form of a bare page id, so a link or an id in a note reaches the right source (G99).

Above the table it says:
- how to check the tool is ready: `<cli> auth status`, or the MCP server being connected. When it is not, the recipe tells the user what to run; it never logs in for them;
- where the org keeps its values. Site, project and IDs go in the org's `CLAUDE.local.md`, never in the recipe;
- for each operation the tool cannot do, what the user does instead. For example, a deploy the host cannot trigger: "tell the user the exact workflow, ref and inputs, and wait".

Copy the closest kit adapter and change it.

**`<name>.yaml`: what it needs and what must ask.**

```yaml
# For an MCP tracker, tool names are relative to the server; install.sh prefixes mcp__<server>__.
requires: { cli: [glab] }        # or { mcp: <server> }; install.sh checks the CLIs
actions:                         # one key per gate; its patterns become ask rules when that gate is ask
  commit: ["Bash(git commit *)"]
  push: ["Bash(git push *)"]
  pr: ["Bash(glab mr create *)"]
  merge: ["Bash(glab mr merge *)"]
  deploy: ["Bash(glab ci run *)"]
  release: ["Bash(glab release create *)"]
```

- **`actions`:** the keys are gate names (`commit`, `push`, `pr`, `merge`, `tracker_write`, `deploy`, `release`). A read-only adapter has `actions: {}`.
- **Gates:** `merge` is always ask (G32), so the merge pattern must catch every way the tool merges.
- **Tracker adapters** list MCP tool names, or `"*"` for every tool of the server.
- **Git-host and observe adapters** list full permission rules.

## Checks before using it

1. `check-jsonschema --schemafile shared/schema/org.schema.json <org folder>/.claude/org.yaml` passes, and the install command from the README applies the org without "a missing adapter".
2. The org's `.claude/settings.json` holds the ask rules you expect for the gates set to `ask`.
3. One read-only operation works in a session, such as tracker `read` or git-host `status`. Then one write behind an ask gate prompts.

## What stays generic in the kit

- **The guard** checks review comments (`DF:`) before `git push`, `gh pr merge` and Bitbucket merges. A merge through another host relies on its ask rule and the review stage.
- **Org-specific deploy targets** need no adapter: workflows (`deploy.on: workflow`, with `inputs`), GitOps deploy repos (`deploy.on: pr`, with `repo` and `path`) and hand-run steps (`manual`) are data in `org.yaml`.
- **Secret stores:** their read commands go in `extra_deny` and their CLIs in `requires.cli`.
