#!/bin/sh
# Agent Starter template entrypoint.
#
# On the FIRST boot only, import the two pre-wired AgentCoffeeBreak
# example workflows (workflows/ in this repo, baked into the image at
# /home/node/acb-workflows) and activate them, then hand over to the
# official n8n entrypoint. A marker file on the persistent volume
# (/home/node/.n8n) makes later boots skip the import, so workflows
# you edited or deleted are never overwritten or resurrected.
#
# If the import ever fails (for example a future n8n version changes
# its CLI), n8n still starts normally — the same two JSON files can
# be imported by hand in the editor (Workflows → Import from File).

set -u

ACB_WORKFLOW_DIR=/home/node/acb-workflows
ACB_MARKER=/home/node/.n8n/.acb-examples-imported-v1

if [ ! -f "$ACB_MARKER" ] && [ -d "$ACB_WORKFLOW_DIR" ]; then
  echo "[acb-template] first boot: importing the AgentCoffeeBreak example workflows..."
  if n8n import:workflow --separate --input="$ACB_WORKFLOW_DIR"; then
    # Activation is best-effort: the workflows also work when you
    # open them in the editor and switch them on yourself.
    n8n update:workflow --id=acbWatchExample01 --active=true || true
    n8n update:workflow --id=acbShoppingExample1 --active=true || true
    mkdir -p /home/node/.n8n
    touch "$ACB_MARKER" || true
    echo "[acb-template] example workflows imported."
  else
    echo "[acb-template] WARNING: workflow import failed — n8n starts anyway."
    echo "[acb-template] Import the JSON files in $ACB_WORKFLOW_DIR manually via the editor."
  fi
fi

exec /docker-entrypoint.sh "$@"
