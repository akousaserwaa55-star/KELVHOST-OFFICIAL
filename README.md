<div align="center">

<img src="docs/banner.svg" alt="KELVBOT WhatsApp Bot" width="100%">

### A fast, self-hosted WhatsApp bot: music and video, AI chat, stickers, games and group tools.

[![WhatsApp Group](https://img.shields.io/badge/WhatsApp-Community-25D366?style=for-the-badge&logo=whatsapp&logoColor=white)](https://chat.whatsapp.com/D1cxu219TR70FRzITua3Eo?s=cl&p=a&iam=2)
[![Pair](https://img.shields.io/badge/Get%20Session-Pair%20Now-C9A227?style=for-the-badge)](https://kelmatixs.vercel.app)
[![Node](https://img.shields.io/badge/Node.js-%E2%89%A5%2020-339933?style=for-the-badge&logo=node.js&logoColor=white)](https://nodejs.org)

[![Stars](https://img.shields.io/github/stars/KELMATIXS/KELVHOST?style=social)](https://github.com/kelmatixs/KELVHOST-OFFICIAL/stargazers)
[![Forks](https://img.shields.io/github/forks/KELMATIXS/KELVHOST?style=social)](https://github.com/kelmatixs/KELVHOST-OFFICIAL/fork)
[![Last commit](https://img.shields.io/github/last-commit/KELMATIXS/KELVHOST?color=blue)](https://github.com/kelmatixs/KELVHOST-OFFICIAL/commits/main)
[![CI](https://github.com/kelmatixs/KELVHOST-OFFICIAL/actions/workflows/ci.yml/badge.svg)](https://github.com/kelmatixs/KELVHOST-OFFICIAL/actions)

[**Get your session**](https://kelmatixs.vercel.app) &nbsp;·&nbsp; [**Deploy guide**](docs/DEPLOY.md) &nbsp;·&nbsp; [**Configuration**](docs/CONFIGURATION.md) &nbsp;·&nbsp; [**Troubleshooting**](docs/TROUBLESHOOTING.md) &nbsp;·&nbsp; [**Community**](https://chat.whatsapp.com/D1cxu219TR70FRzITua3Eo?s=cl&p=a&iam=2)

</div>

---

## What is KELVBOT?

KELVBOT runs on **your own WhatsApp number**. You pair it once, deploy it on a host, and it answers commands in your chats and groups. There is nothing to code: choose a menu style, set a prefix, and go.

| | |
|---|---|
| 🎵 **Music and video** | Search or paste a link: `.play`, `.ytmp3`, `.ytmp4`, `.tiktok` and more |
| 🤖 **AI** | Chat with memory and personas, image generation, describe pictures, writing and study helpers |
| 🖼 **Stickers** | Photos, videos and text to stickers, re-pack with your own name, image effects, saved sticker packs |
| 🎮 **Games** | Trivia, word games, tic-tac-toe, hangman, slots and **Destroy the Ship** (battleship, in a group or in private) |
| 🛡 **Group tools** | 56 group commands and 32 anti-spam, anti-link and moderation commands |
| 🧰 **Tools and info** | 170+ everyday tools and lookups: converters, text tools, weather, QR codes, translation and more |
| 🎨 **11 menu styles** | Numbered, phone-friendly menus you can switch with `.setmenustyle` |

**528 commands in total:** 461 for everyone and 67 that only the owner can see and use. Run `.menu` once the bot is connected. The public list is also in [`docs/commands.json`](docs/commands.json).

---

## 🚀 Quick start

### 1. Get your session ID

1. Open the pairing website: **https://kelmatixs.vercel.app**
2. Sign in with Google, enter your WhatsApp number and enter the pairing code in WhatsApp (*Linked devices → Link with phone number*).
3. Your **session ID** (it starts with `KELV~`) is sent to your WhatsApp chat. Keep it private.

> ⚠️ **Your session ID is a password.** Anyone who has it can use your WhatsApp account. Never post it in an issue, a group or a screenshot.

### 2. Deploy

<div align="center">

[![Deploy to Heroku](https://www.herokucdn.com/deploy/button.svg)](https://heroku.com/deploy?template=https://github.com/kelmatixs/KELVHOST-OFFICIAL)
&nbsp;
[![Deploy to Render](https://render.com/images/deploy-to-render-button.svg)](https://render.com/deploy?repo=https://github.com/kelmatixs/KELVHOST-OFFICIAL)

</div>

Paste your session ID into the **`SESSION_ID`** setting when the host asks for it. The bot has no web page, so on any host it must run as a **worker / background service**, not a web service.

| Where | How |
|---|---|
| **KELVHOST panel** | Create a panel on https://kelmatixs.vercel.app, upload the bot, press Start |
| **Heroku** | Button above (uses `app.json`, `heroku.yml` and the `Dockerfile`) |
| **Render** | Button above (uses `render.yaml`, a Background Worker) |
| **Railway, Koyeb and similar** | New service from this repo: it detects the `Dockerfile`. Add `SESSION_ID`. |
| **Docker** | `docker build -t kelvbot . && docker run -d --name kelvbot --env-file .env -v kelvbot-data:/app/data kelvbot` |
| **VPS or your own computer** | See below |

Step-by-step guides for each: **[docs/DEPLOY.md](docs/DEPLOY.md)**.

### 3. Use it

Send **`.menu`** to the bot. On the first connection the bot also sends a welcome message to your own chat.

---

## 🧑‍💻 Run it yourself

Needs **Node.js 20 or newer**. `ffmpeg` is installed automatically through `ffmpeg-static` when possible (needed for stickers, voice notes and video).

```bash
git clone https://github.com/kelmatixs/KELVHOST-OFFICIAL.git
cd KELVHOST
npm install
SESSION_ID="KELV~XXXX-XXXX-XXXX-XXXX" npm start
```

Without `SESSION_ID`, the console asks whether you want to paste a session ID or request a pairing code for your number. After the first start the session is saved in `data/` and the bot reconnects by itself.

To keep it running in the background: `npm install -g pm2 && pm2 start index.js --name kelvbot`.

---

## ⚙️ Settings

Most settings are changed **from WhatsApp by the owner** (`.setprefix`, `.setbotname`, `.setmenustyle`, `.setmode`, `.settings`, ...). Host settings, such as your session ID and API keys, are environment variables.

| Variable | Required | What it does |
|---|---|---|
| `SESSION_ID` | Yes, when deploying | Your session ID from the pairing website |
| `OWNER_NUMBER` | No | An extra owner (country code, no plus). The paired account is always the owner |
| `GROQ_API_KEY` and other AI keys | No | Fast AI answers. Groq is free: see [docs/API_KEYS.md](docs/API_KEYS.md) |
| `AUTO_JOIN` | No | `false` stops the bot joining the project's community groups on first connect |
| `TZ`, `WA_BROWSER`, `FFMPEG_PATH`, ... | No | Everything else: [docs/CONFIGURATION.md](docs/CONFIGURATION.md) |

A ready-to-copy list is in [`.env.example`](.env.example).

---

## 🔒 Owner controls and security

- **Who is the owner?** The WhatsApp account the bot is paired to, always. You can add one more number with `OWNER_NUMBER`. The owner is decided from the sender WhatsApp reports for each message, never from text someone types.
- **Owner-only commands stay hidden.** Settings, API keys, updates, restart, backup and restore, broadcast, block, join and leave, auto features and the like (67 commands) are not in the menu of anyone else, `.help <command>` pretends they do not exist, the AI assistant is not told about them, and if someone else sends one the bot **does not reply at all**.
- **No built-in owner.** The project ships with no owner number. Nobody, including the author, gets owner rights on your bot.
- **Secrets stay local.** Your session, keys and settings live in `data/`, which is git-ignored and never touched by updates.
- Found a security problem? Please read [SECURITY.md](SECURITY.md) and report it privately.

---

## 📂 Project structure

```
KELVHOST/
├── index.js              Entry point (npm start)
├── src/
│   ├── core/             Connection, message handler, command registry, settings, session, updater
│   ├── lib/              Shared helpers: AI, downloads, media and stickers, menu, group guards
│   └── commands/         All commands, one file per group (cmd-*.js)
├── scripts/              check.js, export-commands.js, obfuscate.js
├── docs/                 Deploy guide, configuration, API keys, troubleshooting, commands.json
├── data/                 Created at runtime: settings, session, saved data (git-ignored)
├── Dockerfile · Procfile · app.json · heroku.yml · render.yaml
└── .env.example
```

## 🔄 Updating

The owner sends **`.update`**: the bot checks the latest GitHub release, installs it and restarts (press Restart on your host if it does not come back). Your `data/` folder is kept. If you forked the project, publish a release in your fork and change `REPO` and `REPOS` in `src/core/meta.js`.

## 🛠 Contributing

Ideas, bug reports and pull requests are welcome. Start with [CONTRIBUTING.md](CONTRIBUTING.md): it explains how a command is written and which checks to run (`npm run check`).

## 🙌 Credits

Built and maintained by **KELMATIXS**. Thanks to the open-source projects this bot stands on, notably [Baileys](https://github.com/WhiskeySockets/Baileys) and [yt-dlp](https://github.com/yt-dlp/yt-dlp).

## 📄 License

This project is shared for personal and educational use. You may fork and modify it for your own bot, but:
- The "Built by KELMATIXS" credit must stay visible in the bot's menu and startup message. It is part of the code and is not meant to be removed or rebranded.
- Reselling or rebranding this project as your own original work, without credit, is not permitted.

<div align="center">

**⚡ Powered by KELMATIXS ⚡**

</div>
