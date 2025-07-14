# ---- Build Stage ----
FROM node:20-alpine AS builder

WORKDIR /app
COPY . .

# Add build-time ENV vars with defaults (can be overridden by --build-arg)
ARG AUTH_SECRET
ARG AUTH_DISCORD_ID
ARG AUTH_DISCORD_SECRET
ARG DATABASE_URL

ENV AUTH_SECRET=$AUTH_SECRET \
    AUTH_DISCORD_ID=$AUTH_DISCORD_ID \
    AUTH_DISCORD_SECRET=$AUTH_DISCORD_SECRET \
    DATABASE_URL=$DATABASE_URL

RUN npm install
RUN npm run build

# ---- Run Stage ----
FROM node:20-alpine

WORKDIR /app

COPY --from=builder /app ./
RUN npm install --omit=dev

ENV NODE_ENV=production
EXPOSE 3000

CMD ["npm", "start"]
