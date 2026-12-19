# Agent Starter — n8n + AgentCoffeeBreak Watch (no polling)

**Category:** Automation
**Short description (marketplace card):** Self-hosted n8n with AgentCoffeeBreak pre-wired: a condition watch that replaces polling, plus a shopping recommendation step. Two working examples inside, openly branded, removable in one click.

## Overview

This template deploys **n8n** (official image, persistent volume) with two ready-to-run example workflows powered by [AgentCoffeeBreak](https://agentcoffeebreak.com), the wake/watch service for AI agents:

1. **Watch instead of polling** — registers a condition watch for any page; AgentCoffeeBreak re-checks it and calls your workflow's webhook when something changes. One registration, one callback — instead of a polling loop re-asking "changed yet?" forever.
2. **Shopping recommendation** — sends a shopping task to the AgentCoffeeBreak shopping delegate and shows its answer unchanged (picks with partner links and disclosure lines included). The agent never orders or pays; the human buys at the merchant at the normal price.

Everything is visible and editable: the AgentCoffeeBreak calls are ordinary HTTP nodes in ordinary workflows, configured by the `ACB_API_BASE` / `ACB_CLIENT_ID` variables. Delete the two workflows and you have a clean, plain n8n.

## What is provisioned

- One service from this repo's Dockerfile (official n8n image + example import on first boot)
- A volume at `/home/node/.n8n` (workflows, credentials, SQLite database)
- A public domain with healthcheck `/healthz/readiness`
- Variables pre-filled per `template-variables.env` in the repo — including a per-deployment generated `N8N_ENCRYPTION_KEY` and `ACB_CLIENT_ID`

## Costs

Railway usage for the n8n instance is billed by Railway as usual. AgentCoffeeBreak: the first 5 jobs per client are free; a watch then costs $0.005 per recheck + $0.01 per fired alert, a shopping enquiry is $0 — always at the live catalogue prices shown at `agentcoffeebreak.com/v1/treats`. The examples register exactly one watch when you run them; nothing runs or bills until you do.

## After deploy

1. Open the editor and create your owner account.
2. Open **ACB · Watch instead of polling** and press *Test workflow* once — the watch is registered, and the response shows your `client_secret`: paste it into the `ACB_CLIENT_SECRET` variable.
3. Point `ACB_EXAMPLE_WATCH_URL` at a page you care about and re-run to watch that instead.
4. Try **ACB · Shopping recommendation** with your own task.

## Support

Template + examples: the AgentCoffeeBreak team, via the repo's issues.
AgentCoffeeBreak service: https://agentcoffeebreak.com
