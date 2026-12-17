# oven/bun 1.4.5-alpine, pinned by digest.
FROM docker.io/oven/bun:1-alpine@sha256:0a00c7befef11ec66adbc46655c64274108124546e32b5be8e571270d8c8ba31
WORKDIR /app
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile --production
COPY src ./src
USER bun
ENV PORT=3824
EXPOSE 3824
CMD ["bun", "run", "src/index.ts"]
