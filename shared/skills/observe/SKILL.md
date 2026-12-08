---
name: observe
description: Check an environment's health after a deploy or on request - new errors, error rate, latency and traffic against the time before - through the org's observability services (Sentry, Grafana, Cloudflare). Use in environment and release watches, or when the user asks "is it healthy", "any errors" (in any language).
---

# Observe

Read-only. Never change a dashboard, an alert or a service.

`$DEVKIT_ORG_CONFIG` is the org's `org.yaml`; when it is unset, use `.claude/org.yaml` in the session's folder or the nearest folder above it. With none, say so in one line, propose `/dev-kit:onboard org`, and stop: never guess a tracker, a host or a gate.

1. Read the services: `yq '.observe' "$DEVKIT_ORG_CONFIG"` (each `adapter` and optional `server`) and, for a watch, the environment's `watch` (`observe` list and `minutes`). Projects, dashboards, zones and URLs are in the org's `CLAUDE.local.md`.
2. For each adapter, read the org's own `<org folder>/.claude/adapters/observe/<adapter>.md` when it exists, else `adapters/<adapter>.md` in this skill's folder (G98). If its MCP server is not connected, tell the user to run `/mcp` and authenticate it (a local server's token comes only from `install.sh`, G38).
3. Compare a window after the change (the deploy time, from the run or the tag) with the same length before it.

## Report

One table per environment: signal, before, after, verdict (ok, worse, new). Then one line: healthy, or what regressed with the link to it. A watch repeats this with `/loop` every few minutes until `minutes` have passed, and stops early on a clear regression.

## Thresholds

Unless the org's `AGENTS.md` says otherwise: any new error group with more than a few events is "new"; an error rate or p95 latency more than 50% above the before window is "worse"; traffic dropping by more than half is "worse".
