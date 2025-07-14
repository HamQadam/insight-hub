# ---- Build Stage ----
FROM node:20-alpine AS builder

WORKDIR /app
COPY . .

# Accept environment variables as build arguments
ARG AUTH_SECRET
ARG AUTH_DISCORD_ID
ARG AUTH_DISCORD_SECRET
ARG DATABASE_URL

# Set them as environment variables
ENV AUTH_SECRET=$AUTH_SECRET
ENV AUTH_DISCORD_ID=$AUTH_DISCORD_ID
ENV AUTH_DISCORD_SECRET=$AUTH_DISCORD_SECRET
ENV DATABASE_URL=$DATABASE_URL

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
