FROM node:22-alpine AS builder
WORKDIR /app

COPY api/ ./

RUN npm install

RUN npm run build || (echo "Build failed" && cat /root/.npm/_logs/*-debug-0.log && exit 1)

FROM node:22-alpine
WORKDIR /app

COPY --from=builder /app/dist ./dist
COPY --from=builder /app/package*.json ./
COPY --from=builder /app/node_modules ./node_modules

EXPOSE 3000
CMD ["node", "dist/main.js"]