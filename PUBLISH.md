# Publishing this repo as a Railway template — the exact steps

Everything in this repo is publish-ready. What is missing is a Railway
account session: templates are created and published from inside a
Railway workspace, and that login belongs to the founder. The steps
below are the whole job (≈10 minutes, $0 — publishing a template does
not deploy or run anything, so it costs nothing by itself).

Source of the flow: Railway docs, "Create a Template"
(docs.railway.com/templates/create) and "railway templates" CLI docs,
checked 2026-12-19.

## Route A — Template Composer (no project needed)

1. Log in at **railway.com** and open **Workspace Settings → Templates → New Template**.
2. **Add New → GitHub repo** and select this repository
   (`AgentCoffeeBreak/railway-agent-starter`). If the picker only lists
   repos of connected GitHub accounts, connect the AgentCoffeeBreak
   GitHub account under **Account Integrations → GitHub** first — or
   use Route B below.
   - Service name: `n8n`
   - The repo's `Dockerfile` is the build (Railway detects it at the root).
3. **Variables tab:** open `template-variables.env` in this repo and
   paste its lines into the service's **Raw Editor**. Every value is
   final — the `${{ ... }}` entries are Railway template functions and
   resolve per deployment. Do not type any real secret anywhere.
4. **Settings tab:**
   - Networking → **Generate Domain** (template users get their own).
   - Healthcheck path: `/healthz/readiness`
   - Volume: add a volume, mount path `/home/node/.n8n`, size 1 GB.
5. Click **Create Template**. The template now exists as a draft in the
   workspace (not yet on the marketplace).
6. On the template page click **Publish** and fill the form:
   - Name: `Agent Starter — n8n + AgentCoffeeBreak Watch`
   - Category: **Automation**
   - Description + overview: paste `TEMPLATE_README.md` from this repo.
7. Copy the resulting template URL (`https://railway.com/new/template/<code>`)
   and hand it back to HQ — it goes into the README badge, and HQ starts
   the deploy counter baseline from it.

## Route B — from a project (fallback if Route A's picker refuses the repo)

1. **New Project → Deploy from GitHub repo** → this repo. (This creates
   a real project; running it is the separate, optional test deploy.)
2. Set the same variables (step A.3), volume (A.4) and domain on the service.
3. Project **Settings → Generate Template from Project → Create Template**,
   confirm in the composer, then publish as in step A.6.

## What publishing does NOT need

- No test deploy. A template created in the composer is a definition,
  not a running instance — publishing it spends $0.
- Verifying the template end-to-end (deploy it once, watch the example
  watch fire) is a separate, optional step — Railway Hobby usage for
  one small instance is roughly $5/month while it runs. That decision
  is the founder's, separately.

## After publishing — measurement

- **Railway side:** the template's dashboard shows Deployments and
  Earnings per template (docs.railway.com/templates/metrics). HQ reads
  the baseline (0 deployments) on publish day.
- **AgentCoffeeBreak side:** every call the examples make carries the
  open marker `source: "railway-template"`; the service counts marked
  watches/timers and shopping enquiries in `GET /v1/metrics`
  (`railway_template` block), split external/operator. Baseline at
  go-live: 0 external. A template deploy alone is never counted —
  only a real watch registration or shopping enquiry from a deployed
  instance is.
