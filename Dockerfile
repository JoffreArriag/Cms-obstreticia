# ─── Stage 1: Build Angular ───────────────────────────────────────────────────
FROM node:20-alpine AS build

WORKDIR /app

# Copiar manifiestos de dependencias primero (aprovecha caché de Docker)
COPY package*.json ./
RUN npm install

# Copiar el resto del código fuente
COPY . .

# Build de producción — output en /app/dist/cms-obstetricia/browser
RUN npx ng build --configuration production

# ─── Stage 2: Servir con NGINX ────────────────────────────────────────────────
FROM nginx:alpine

# Copiar los archivos estáticos compilados al directorio de NGINX
COPY --from=build /app/dist/cms-obstetricia/browser /usr/share/nginx/html

EXPOSE 80
