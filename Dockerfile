FROM node:22-bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends curl unzip ca-certificates && rm -rf /var/lib/apt/lists/*
WORKDIR /app
RUN curl -fsSL -o src.zip https://github.com/PlanEhab2025/cashcheck/releases/download/source-v1.4.0/2-share-service5.zip && unzip -q src.zip && rm src.zip
RUN corepack enable && corepack prepare pnpm@10.18.0 --activate
RUN CI=1 pnpm install --frozen-lockfile
RUN pnpm build
ENV NODE_ENV=production
ENV PORT=3000
EXPOSE 3000
CMD ["node", "dist/index.js"]
