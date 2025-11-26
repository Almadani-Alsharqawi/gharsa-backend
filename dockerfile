# ============================
# Build Stage
# ============================
FROM node:18-alpine AS builder

RUN apk add --no-cache python3 make g++ bash libc6-compat

WORKDIR /app

COPY package*.json ./

# Install ALL deps for build
RUN npm ci --ignore-scripts=false

COPY . .

RUN npm run build

# Remove dev deps and keep only production deps
RUN rm -rf node_modules && npm ci --production

# ============================
# Runtime Stage
# ============================
FROM node:18-alpine

RUN apk add --no-cache bash openssl tzdata ca-certificates

WORKDIR /app

COPY --from=builder /app .

ENV NODE_ENV=production
EXPOSE 1337

CMD ["npm", "run", "start"]
