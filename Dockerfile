# Agent Starter — n8n with AgentCoffeeBreak pre-wired.
#
# Base: the official n8n image. This Dockerfile only adds the two
# example workflows and a first-boot entrypoint that imports them
# (see entrypoint.sh). Nothing else about n8n is changed.
FROM docker.n8n.io/n8nio/n8n:latest

USER root
COPY workflows/ /home/node/acb-workflows/
COPY entrypoint.sh /acb-entrypoint.sh
RUN chmod +x /acb-entrypoint.sh \
 && chown -R node:node /home/node/acb-workflows
USER node

ENTRYPOINT ["tini", "--", "/acb-entrypoint.sh"]
CMD ["start"]
