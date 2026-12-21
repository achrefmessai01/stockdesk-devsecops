FROM node:25-bookworm-slim@sha256:81db02c4b671288a03915da9534dbd54f96d0e7c24d80ccc54f5b36b2e684370

WORKDIR /app
ENV NODE_ENV=production
# No third-party dependencies: no install step or npm lifecycle scripts needed.
COPY --chown=root:root package.json ./
COPY --chown=root:root src/ ./src/
USER 1000:1000
EXPOSE 3000
CMD ["node", "src/server.js"]
