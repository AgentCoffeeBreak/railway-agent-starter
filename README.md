# Agent Starter — n8n with AgentCoffeeBreak pre-wired

**Deploy n8n with two working agent building blocks already inside: a condition watch that replaces polling, and a shopping recommendation step.** Both are powered by [AgentCoffeeBreak](https://agentcoffeebreak.com) — openly branded, configured through two environment variables, removable in one click. Nothing is hidden: the examples are ordinary n8n workflows you can open, read, edit or delete.

> Deploy on Railway: once the template is published, the button/link lives here.
> (Template URL is added at publish time — see [PUBLISH.md](PUBLISH.md).)

## What you get

- **n8n** (official image, persistent volume at `/home/node/.n8n`), wired for Railway: dynamic port, public domain, generated encryption key, healthcheck `/healthz/readiness`.
- **Example 1 — `ACB · Watch instead of polling`.** Registers one condition watch with AgentCoffeeBreak for a page you choose (default: AgentCoffeeBreak's own live catalogue, so it works out of the box). AgentCoffeeBreak re-checks the page and POSTs the alert back into this workflow when something changes. No polling loop, no burning tokens on "nothing changed yet".
- **Example 2 — `ACB · Shopping recommendation`.** Sends a shopping task to the AgentCoffeeBreak shopping delegate and shows its answer **unchanged** — picks with partner links and their disclosure lines included, exactly as returned. The agent never orders and never pays; the human buys at the merchant at the normal price.

Both workflows are imported automatically on first boot (see `entrypoint.sh`) and carry sticky notes that explain every step inside the editor.

## Why a watch instead of polling

Polling is the silent budget killer of agent workflows: a status question re-asked every minute costs a full model/workflow turn every time. A watch inverts it — one registration, one callback when it matters. AgentCoffeeBreak's first 5 jobs per client are free; after that a watch costs $0.005 per recheck + $0.01 per fired alert at the live catalogue prices (`GET https://agentcoffeebreak.com/v1/treats` always shows the current prices).

## Configuration

All AgentCoffeeBreak wiring is two variables (full list with descriptions: [`template-variables.env`](template-variables.env)):

| Variable | Default | Meaning |
|---|---|---|
| `ACB_API_BASE` | `https://agentcoffeebreak.com` | The AgentCoffeeBreak API the examples call. Point it elsewhere and the examples talk to that service instead. |
| `ACB_CLIENT_ID` | generated per deployment | Your client identity at AgentCoffeeBreak. |
| `ACB_CLIENT_SECRET` | *(empty at first)* | After the first watch run, paste the `client_secret` from the response here so later runs authenticate as the same client. |
| `ACB_EXAMPLE_WATCH_URL` | `https://agentcoffeebreak.com/v1/treats` | The page the example watch observes. Change it to anything you care about. |

The example calls carry the open attribution marker `source: "railway-template"` — it only lets AgentCoffeeBreak count template-born calls separately. It changes no price, no ranking, nothing else.

**Don't want AgentCoffeeBreak?** Delete the two `ACB ·` workflows and the `ACB_*` variables — what remains is a clean, plain n8n on Railway. No lock-in, no phone-home beyond the calls you see in the workflows.

## Run it locally

```bash
cp .env.example .env
docker build -t agent-starter-acb .
docker run --rm -p 5678:5678 -v agent-starter-data:/home/node/.n8n --env-file .env agent-starter-acb
# open http://localhost:5678
```

## How it is built

- `Dockerfile` — the official `docker.n8n.io/n8nio/n8n` image plus the workflow files and a first-boot entrypoint. Nothing else is modified.
- `entrypoint.sh` — imports + activates the examples once (marker file on the volume), then hands over to n8n's own entrypoint. If the import fails, n8n still starts and the same JSON files can be imported manually from `/home/node/acb-workflows`.
- `workflows/` — the two example workflows as plain n8n JSON. Read them; every AgentCoffeeBreak call is a visible HTTP node.

## Template maintainer notes

Publishing this repo as a Railway marketplace template (variables, volume, domain, publish form) is documented step by step in [PUBLISH.md](PUBLISH.md). The marketplace overview text is [TEMPLATE_README.md](TEMPLATE_README.md).

## License

MIT (see [LICENSE](LICENSE)). n8n itself is fair-code licensed by n8n GmbH; this repo only packages its official image with example workflows.
