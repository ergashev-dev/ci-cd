# ---------- 1. deps: paketlarni o'rnatish ----------
FROM node:22-alpine AS deps
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci

# ---------- 2. builder: Next.js production build ----------
FROM node:22-alpine AS builder
WORKDIR /app
ENV NEXT_TELEMETRY_DISABLED=1
COPY --from=deps /app/node_modules ./node_modules
COPY . .
# git bo'sh papkani saqlamaydi, shuning uchun public/ yo'q bo'lsa yaratamiz
RUN mkdir -p public && npm run build

# ---------- 3. runner: faqat ishga tushirish uchun kerakli fayllar ----------
FROM node:22-alpine AS runner
WORKDIR /app
ENV NODE_ENV=production
ENV NEXT_TELEMETRY_DISABLED=1
ENV PORT=3000
ENV HOSTNAME=0.0.0.0

COPY --from=builder --chown=node:node /app/public ./public
COPY --from=builder --chown=node:node /app/.next/standalone ./
COPY --from=builder --chown=node:node /app/.next/static ./.next/static

# root emas, oddiy user bilan ishlaydi
USER node
EXPOSE 3000
CMD ["node", "server.js"]
