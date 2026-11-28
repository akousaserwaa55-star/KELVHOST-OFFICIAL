# Deploy guide

Every method needs the same two things: your **session ID** (see [PAIRING.md](PAIRING.md)) and a place that keeps a Node.js program running. The bot has **no web page and opens no port**, so on every host choose a *worker / background service*, never a web service.

> Keep your session ID private. Put it in the host's **environment variables**, never in the code or in a public repository.

Contents: [KELVHOST panel](#kelvhost-panel) · [Heroku](#heroku) · [Render](#render) · [Railway, Koyeb and similar](#railway-koyeb-and-similar) · [Docker](#docker) · [VPS or your own computer](#vps-or-your-own-computer)

---

## KELVHOST panel

1. Open https://kelmatixs.vercel.app and sign in with Google.
2. Create a panel, then pair your number to get your session ID.
3. Download the bot, upload it to your panel and press **Start**.
4. Either set `SESSION_ID` as a startup variable, or paste the session ID when the console asks for it.

## Heroku

1. Press the **Deploy to Heroku** button in the [README](https://github.com/KELMATIXS/KELVHOST#readme).
2. Fill in `SESSION_ID` (and optionally `OWNER_NUMBER`, `GROQ_API_KEY`).
3. After the deploy, open **Resources** and make sure the **worker** dyno is on (the *web* dyno is not used).

The deploy uses `app.json`, `heroku.yml` and the `Dockerfile`. Heroku's file system is wiped on every restart, so the bot restores your session from `SESSION_ID` each time it starts.

## Render

1. Press the **Deploy to Render** button in the [README](https://github.com/KELMATIXS/KELVHOST#readme), or create a **Background Worker** from this repository (runtime: Docker).
2. Add `SESSION_ID` (and optionally `OWNER_NUMBER`).

Render uses `render.yaml`. A background worker is a paid service type on Render, so check their current pricing. If your plan supports disks, attach one at `/app/data` so the session survives restarts.

## Railway, Koyeb and similar

1. Create a new service from this GitHub repository. The platform detects the `Dockerfile`.
2. Choose a **worker** type if the platform asks (no port, no health check).
3. Add the variable `SESSION_ID`.
4. If the platform offers persistent storage, mount it at `/app/data`.

## Docker

```bash
git clone https://github.com/KELMATIXS/KELVHOST.git && cd KELVHOST
cp .env.example .env        # then edit .env and set SESSION_ID
docker build -t kelvbot .
docker run -d --name kelvbot --restart unless-stopped --env-file .env -v kelvbot-data:/app/data kelvbot
docker logs -f kelvbot
```

The volume keeps your settings and session when the container is replaced.

## VPS or your own computer

Needs **Node.js 20+** and `git`.

```bash
git clone https://github.com/KELMATIXS/KELVHOST.git && cd KELVHOST
npm install
SESSION_ID="KELV~XXXX-XXXX-XXXX-XXXX" npm start
```

Run it in the background and restart it on crashes or reboots with [pm2](https://pm2.keymetrics.io/):

```bash
npm install -g pm2
SESSION_ID="KELV~XXXX-XXXX-XXXX-XXXX" pm2 start index.js --name kelvbot
pm2 save && pm2 startup
```

---

## After it starts

- The console shows the number it connected as. On the first connection the bot sends a welcome message to your own WhatsApp chat.
- Send `.menu` from any chat. As the owner you also see the owner-only section.
- If something does not work, see [TROUBLESHOOTING.md](TROUBLESHOOTING.md).
