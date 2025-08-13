FROM oven/bun:latest AS builder
WORKDIR /app
COPY package*.json bun.lock* ./
RUN --mount=type=cache,target=/root/.bun \
    bun install --frozen-lockfile

FROM oven/bun:latest AS runner
WORKDIR /app
COPY package*.json bun.lock* svelte.config.js ./
COPY --from=builder /app/node_modules ./node_modules
RUN bun install --frozen-lockfile

EXPOSE 3000
