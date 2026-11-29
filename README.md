<div align="center">

<img src="docs/banner.svg" alt="KELVBOT: a self-hosted WhatsApp bot" width="100%">

<br>

**Music and video, AI chat, stickers, games and group tools.<br>Runs on your own WhatsApp number. Pair once, deploy anywhere.**

<br>

[![WhatsApp Community](https://img.shields.io/badge/WhatsApp-Community-25D366?style=for-the-badge&logo=whatsapp&logoColor=white)](https://chat.whatsapp.com/D1cxu219TR70FRzITua3Eo?s=cl&p=a&iam=2)
[![Get Session](https://img.shields.io/badge/Get%20Session-Pair%20Now-C9A227?style=for-the-badge)](https://kelmatixs.vercel.app)
[![Node](https://img.shields.io/badge/Node.js-%E2%89%A5%2020-339933?style=for-the-badge&logo=node.js&logoColor=white)](https://nodejs.org)

[![Version](https://img.shields.io/badge/version-1.9.3-4aa8ff?style=flat-square)](CHANGELOG.md)
[![Commands](https://img.shields.io/badge/commands-529-3ef0b6?style=flat-square)](docs/commands.json)
[![Stars](https://img.shields.io/github/stars/KELMATIXS/KELVHOST?style=flat-square&color=a77bff)](https://github.com/kelmatixs/KELVHOST-OFFICIAL/stargazers)
[![Forks](https://img.shields.io/github/forks/KELMATIXS/KELVHOST?style=flat-square&color=a77bff)](https://github.com/kelmatixs/KELVHOST-OFFICIAL/fork)
[![Last commit](https://img.shields.io/github/last-commit/KELMATIXS/KELVHOST?style=flat-square&color=4aa8ff)](https://github.com/kelmatixs/KELVHOST-OFFICIAL/commits/main)
[![CI](https://github.com/kelmatixs/KELVHOST-OFFICIAL/actions/workflows/ci.yml/badge.svg)](https://github.com/kelmatixs/KELVHOST-OFFICIAL/actions)

[**Get your session**](https://kelmatixs.vercel.app) &nbsp;·&nbsp; [**Deploy guide**](docs/DEPLOY.md) &nbsp;·&nbsp; [**Configuration**](docs/CONFIGURATION.md) &nbsp;·&nbsp; [**Troubleshooting**](docs/TROUBLESHOOTING.md) &nbsp;·&nbsp; [**Community**](https://chat.whatsapp.com/D1cxu219TR70FRzITua3Eo?s=cl&p=a&iam=2)

</div>

<img src="docs/divider.svg" alt="" width="100%">

## ✨ What is KELVBOT?

KELVBOT runs on **your own WhatsApp number**. You pair it once, deploy it on a host, and it answers commands in your chats and groups. There is nothing to code: pick a menu style, set a prefix (or none), choose a language, and go.

<div align="center">

<img src="docs/features.svg" alt="Features: music and video, AI, stickers, games, group tools, tools and info" width="100%">

</div>

**529 commands in total.** Send `.menu` once the bot is connected. The public list is also in [`docs/commands.json`](docs/commands.json).

<img src="docs/divider.svg" alt="" width="100%">

## 🔥 Fan favourites

The commands people install KELVBOT for. **ANYONE** means everyone can use it. **YOU** means the person who paired that bot: so every user gets these on their own bot, they just are not open to strangers in a chat.

<div align="center">

<img src="docs/favourites.svg" alt="Fan favourites: .vv, emoji and sticker save, autoviewonce, getpp, autostatus, sticker commands" width="100%">

</div>

<img src="docs/divider.svg" alt="" width="100%">

## 🆕 What's new in 1.9.3

<div align="center">

<img src="docs/whatsnew.svg" alt="What's new in 1.9.3: roles, one continuous menu, no-prefix mode, bot language, private mode, sudo, pairing fixes" width="100%">

</div>

<img src="docs/divider.svg" alt="" width="100%">

## 🚀 Quick start

### 1. Get your session ID

1. Open the pairing website: **https://kelmatixs.vercel.app**
2. Sign in with Google, enter your WhatsApp number and type the pairing code into WhatsApp (*Linked devices → Link with phone number*).
3. Your **session ID** (it starts with `KELV~`) is sent to your WhatsApp chat. Keep it private.

> [!WARNING]
> **Your session ID is a password.** Anyone who has it can use your WhatsApp account. Never post it in an issue, a group or a screenshot.

No website? Message any KELVBOT in a **DM** with `.pair 233501234567` (your number, country code first) and it sends you a session ID. Or start the bot without one and choose *pairing code* in the console.

### 2. Deploy

<div align="center">

[![Deploy to Heroku](https://www.herokucdn.com/deploy/button.svg)](https://heroku.com/deploy?template=https://github.com/kelmatixs/KELVHOST-OFFICIAL)
&nbsp;
[![Deploy to Render](https://render.com/images/deploy-to-render-button.svg)](https://render.com/deploy?repo=https://github.com/kelmatixs/KELVHOST-OFFICIAL)

</div>

Paste your session ID into the **`SESSION_ID`** setting when the host asks for it. The bot has no web page, so on any host it must run as a **worker / background service**, not a web service.

<details>
<summary><b>Other hosts (panel, Railway, Koyeb, Docker, VPS)</b></summary>

<br>

| Where | How |
|---|---|
| **KELVHOST panel** | Create a panel on https://kelmatixs.vercel.app, upload the bot, press Start |
| **Heroku** | Button above (uses `app.json`, `heroku.yml` and the `Dockerfile`) |
| **Render** | Button above (uses `render.yaml`, a Background Worker) |
| **Railway, Koyeb and similar** | New service from this repo: it detects the `Dockerfile`. Add `SESSION_ID`. |
| **Docker** | `docker build -t kelvbot . && docker run -d --name kelvbot --env-file .env -v kelvbot-data:/app/data kelvbot` |
| **VPS or your own computer** | See the next section |

Step-by-step guides for each: **[docs/DEPLOY.md](docs/DEPLOY.md)**.

</details>

### 3. Use it

Send **`.menu`** to the bot. On the first connection it also sends a welcome message to your own chat.

<img src="docs/divider.svg" alt="" width="100%">

## 🧑‍💻 Run it yourself

Needs **Node.js 20 or newer**. `ffmpeg` is installed through `ffmpeg-static` when possible (needed for stickers, voice notes and video).

```bash
git clone https://github.com/kelmatixs/KELVHOST-OFFICIAL.git
cd KELVHOST
npm install
SESSION_ID="KELV~XXXX-XXXX-XXXX-XXXX" npm start
```

Without `SESSION_ID`, the console asks whether you want to paste a session ID or request a pairing code for your number. After the first start the session is saved in `data/` and the bot reconnects by itself.

Keep it running in the background: `npm install -g pm2 && pm2 start index.js --name kelvbot`

<img src="docs/divider.svg" alt="" width="100%">

## 🔐 Who can do what

KELVBOT has three levels of access. The level is decided from the sender WhatsApp reports for each message, never from text someone types.

<div align="center">

<img src="docs/roles.svg" alt="Three access levels: Everyone, Bot owner, Creator" width="100%">

</div>

**Creator-only commands** (they belong to the project, not to each deployment): API keys and cookies (`.setkey`, `.keys`, `.apicheck`, `.setytcookies`), AI persona and training (`.persona`, `.train`, `.untrain`, `.traininglist`), `.broadcast`, `.requiregroup`, `.pairedusers`, and the server tools `.backup`, `.restore`, `.maintenance`, `.listgroups`, `.sysinfo`, `.stats`.

> [!NOTE]
> Being open about it: the creator's number has full admin rights on every copy of the bot. If you are not comfortable with that, do not deploy it. Commands that are not for you simply show a lock message, and in no-prefix mode they stay silent.

Only the **real owner** can add or remove sudo users. Sudo users can run owner commands but cannot change who else is sudo.

<img src="docs/divider.svg" alt="" width="100%">

## ⚙️ Settings

Most settings are changed **from WhatsApp by the bot owner**:

<div align="center">

<img src="docs/settings.svg" alt="Settings you change from WhatsApp" width="100%">

</div>

Host settings, such as your session ID and API keys, are environment variables:

| Variable | Required | What it does |
|---|---|---|
| `SESSION_ID` | Yes, when deploying | Your session ID from the pairing website |
| `AUTO_JOIN` | No | `false` stops the bot joining the project's community groups on first connect |
| `PAIR_API` | No | Use your own pairing service instead of the default |
| `WA_BROWSER` | No | `web` or `macos` to use a browser identity instead of Android (needs a re-pair) |
| `TZ`, `FFMPEG_PATH`, ... | No | Everything else: [docs/CONFIGURATION.md](docs/CONFIGURATION.md) |
| `GROQ_API_KEY` and other AI keys | No | Fast AI answers. Groq is free: see [docs/API_KEYS.md](docs/API_KEYS.md) |
| `YT_COOKIES_URL` or `YT_COOKIES_B64` | No | Fresh YouTube cookies for `.play` and video downloads. Re-read every 6 hours, so one update renews every bot |
| `AI_KNOWLEDGE_URL` | No | A plain text file, one fact per line, that teaches every copy of the AI at once |

A ready-to-copy list is in [`.env.example`](.env.example).

<img src="docs/divider.svg" alt="" width="100%">

## 📂 Project structure

<details>
<summary><b>Show the folder layout</b></summary>

```
KELVHOST/
├── index.js              Entry point (npm start)
├── src/
│   ├── core/             Connection, handler, command registry, roles, settings, session, updater
│   ├── lib/              Shared helpers: AI, language, downloads, media, menu, group guards
│   └── commands/         All commands, one file per group (cmd-*.js)
├── scripts/              check.js, export-commands.js, obfuscate.js
├── docs/                 Deploy guide, configuration, API keys, troubleshooting, commands.json
├── data/                 Created at runtime: settings, session, saved data (git-ignored)
├── Dockerfile · Procfile · app.json · heroku.yml · render.yaml
└── .env.example
```

Who may run which command lives in one place: `src/core/roles.js`.

</details>

## 🔄 Updating

The bot owner sends **`.update`**: the bot checks the latest GitHub release, installs it and restarts (press Restart on your host if it does not come back). Your `data/` folder is kept. If you forked the project, publish a release in your fork and change `REPO` and `REPOS` in `src/core/meta.js`.

### Changing the version (maintainers)

One command updates `package.json`, the README badge and both banners (`docs/banner.svg`, `docs/whatsnew.svg`):

```bash
npm run version:set -- 1.9.4
```

Commit, then publish a GitHub release tagged `v1.9.4`. Bots update from that release with `.update`.

## 🛠 Contributing

Ideas, bug reports and pull requests are welcome. Start with [CONTRIBUTING.md](CONTRIBUTING.md): it explains how a command is written and which checks to run (`npm run check`). Found a security problem? Please read [SECURITY.md](SECURITY.md) and report it privately.

## 🙌 Credits

Built and maintained by **KELMATIXS**. Thanks to the open-source projects this bot stands on, notably [Baileys](https://github.com/WhiskeySockets/Baileys) and [yt-dlp](https://github.com/yt-dlp/yt-dlp).

## 📄 License

This project is shared for personal and educational use. You may fork and modify it for your own bot, but:
- The "Built by KELMATIXS" credit must stay visible in the bot's menu and startup message. It is part of the code and is not meant to be removed or rebranded.
- Reselling or rebranding this project as your own original work, without credit, is not permitted.

<img src="docs/divider.svg" alt="" width="100%">

<div align="center">

**⚡ Powered by KELMATIXS ⚡**

<sub>If KELVBOT helps you, a ⭐ on the repo means a lot.</sub>

</div>
