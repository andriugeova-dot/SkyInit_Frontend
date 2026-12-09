# Frontend de SkyInit (Astro SSR con @astrojs/node) para Render
FROM node:22-slim

WORKDIR /app

# Astro lee estas variables al compilar: Render las pasa como argumentos de build
ARG BACKEND_URL
ARG PUBLIC_BACKEND_URL
ENV BACKEND_URL=$BACKEND_URL
ENV PUBLIC_BACKEND_URL=$PUBLIC_BACKEND_URL

COPY package*.json ./
RUN npm ci

COPY . .
RUN npm run build

# El servidor de Astro escucha en HOST:PORT (Render define PORT)
ENV HOST=0.0.0.0
ENV PORT=4321
EXPOSE 4321
CMD ["node", "./dist/server/entry.mjs"]
