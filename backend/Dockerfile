# ===========================================
# Backend Dockerfile - Fastify + Node.js
# ===========================================

# Stage 1: Dependencies
FROM node:20-alpine AS deps

WORKDIR /app

# Installa dipendenze per Playwright
RUN apk add --no-cache \
    chromium \
    nss \
    freetype \
    harfbuzz \
    ca-certificates \
    ttf-freefont

# Copia package files
COPY package*.json ./

# Installa dipendenze
RUN npm ci --only=production

# Stage 2: Builder
FROM node:20-alpine AS builder

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .

# Genera Prisma client
RUN npx prisma generate

# Build TypeScript
RUN npm run build

# Stage 3: Runner
FROM node:20-alpine AS runner

WORKDIR /app

# Installa dipendenze per Playwright/Chromium
RUN apk add --no-cache \
    chromium \
    nss \
    freetype \
    harfbuzz \
    ca-certificates \
    ttf-freefont \
    curl

# Imposta variabili per Playwright
ENV PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1
ENV PLAYWRIGHT_CHROMIUM_EXECUTABLE_PATH=/usr/bin/chromium-browser

# Crea utente non-root
RUN addgroup --system --gid 1001 nodejs
RUN adduser --system --uid 1001 fastify

# Copia dipendenze da stage deps
COPY --from=deps /app/node_modules ./node_modules

# Copia build e prisma da stage builder
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/node_modules/.prisma ./node_modules/.prisma
COPY --from=builder /app/prisma ./prisma

# Copia package.json per riferimento
COPY package.json ./

# Crea file feeds.json vuoto se non esiste
RUN echo '{"feeds": []}' > /app/feeds.json && chown fastify:nodejs /app/feeds.json

# Imposta permessi
RUN chown -R fastify:nodejs /app

USER fastify

EXPOSE 8080

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:8080/health || exit 1

# Avvia con migration automatica
CMD ["sh", "-c", "npx prisma migrate deploy && node dist/index.js"]
