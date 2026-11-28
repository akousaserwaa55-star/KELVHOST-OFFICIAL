FROM node:20-bookworm-slim

# git: some WhatsApp library dependencies are fetched from GitHub.  ffmpeg: stickers, voice notes and video.
RUN apt-get update \
 && apt-get install -y --no-install-recommends git ca-certificates ffmpeg \
 && rm -rf /var/lib/apt/lists/*

ENV NODE_ENV=production
WORKDIR /app

COPY package*.json ./
RUN npm install --omit=dev --no-audit --no-fund && npm cache clean --force

COPY . .

# Settings, the WhatsApp session and downloads live in /app/data. Mount a volume here to keep them across restarts.
VOLUME ["/app/data"]

CMD ["node", "index.js"]
