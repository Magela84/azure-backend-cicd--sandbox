# Stage 1: Install production dependencies
FROM oven/bun:1 AS dependencies

WORKDIR /app

COPY package.json bun.lock ./

RUN bun install --production --frozen-lockfile

# Stage 2: Prepare the runtime image
FROM oven/bun:1 AS release

WORKDIR /app

COPY --from=dependencies /app/node_modules ./node_modules
COPY package.json index.ts ./

ENV NODE_ENV=production

USER bun

EXPOSE 3333

CMD ["bun", "run", "start"]