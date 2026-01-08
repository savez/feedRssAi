# ===========================================
# Frontend Dockerfile - Vue.js + Nginx
# ===========================================

# Stage 1: Build
FROM node:20-alpine AS builder

WORKDIR /app

# Copia package files
COPY package*.json ./

# Installa dipendenze
RUN npm ci

# Copia sorgenti
COPY . .

# Build per produzione
RUN npm run build

# Stage 2: Nginx per servire i file statici
FROM nginx:alpine AS runner

# Rimuovi configurazione default
RUN rm /etc/nginx/conf.d/default.conf

# Copia configurazione Nginx custom
COPY nginx.conf /etc/nginx/conf.d/

# Copia build da stage precedente
COPY --from=builder /app/dist /usr/share/nginx/html

# Esponi porta 80
EXPOSE 80

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD curl -f http://localhost/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
