# The launchpad server. Holds no keys: it only reads the chain, stores reveals/objections/metadata, builds unsigned transactions.
FROM node:22-slim
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force
COPY chain.mjs server.mjs ./
COPY card ./card
# files may arrive readable by their owner only (copied from a Mac): let the node user read them
RUN chmod -R a+rX /app && mkdir -p /data && chown node:node /data
USER node
# the open problem list (list.json and its statements) is mounted read-only at /list
ENV PORT=8787 DATA_DIR=/data TRUST_PROXY=1 LIST_FILE=/list/list.json
EXPOSE 8787
HEALTHCHECK --interval=30s --timeout=5s CMD node -e "fetch('http://127.0.0.1:8787/api/health').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))"
CMD ["node", "server.mjs"]
