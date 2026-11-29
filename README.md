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
[![Stars](https://img.shields.io/github/stars/KELMATIXS/KELVHOST?style=flat-square&color=a77bff)](https://github.com/KELMATIXS/KELVHOST/stargazers)
[![Forks](https://img.shields.io/github/forks/KELMATIXS/KELVHOST?style=flat-square&color=a77bff)](https://github.com/KELMATIXS/KELVHOST/fork)
[![Last commit](https://img.shields.io/github/last-commit/KELMATIXS/KELVHOST?style=flat-square&color=4aa8ff)](https://github.com/KELMATIXS/KELVHOST/commits/main)
[![CI](https://github.com/KELMATIXS/KELVHOST/actions/workflows/ci.yml/badge.svg)](https://github.com/KELMATIXS/KELVHOST/actions)

[**Get your session**](https://kelmatixs.vercel.app) &nbsp;·&nbsp; [**Deploy guide**](docs/DEPLOY.md) &nbsp;·&nbsp; [**Configuration**](docs/CONFIGURATION.md) &nbsp;·&nbsp; [**Troubleshooting**](docs/TROUBLESHOOTING.md) &nbsp;·&nbsp; [**Community**](https://chat.whatsapp.com/D1cxu219TR70FRzITua3Eo?s=cl&p=a&iam=2)

</div>

<img src="docs/divider.svg" alt="" width="100%">

## ✨ What is KELVBOT?

KELVBOT runs on **your own WhatsApp number**. You pair it once, deploy it on a host, and it answers commands in your chats and groups. There is nothing to code: pick a menu style, set a prefix (or none), choose a language, and go.

<table>
<tr>
<td width="33%" valign="top">

### 🎵 Music and video
Search or paste a link: `.play`, `.ytmp3`, `.ytmp4`, `.tiktok` and more.

</td>
<td width="33%" valign="top">

### 🤖 AI
Chat with memory and personas, image generation, describe pictures, writing and study helpers.

</td>
<td width="33%" valign="top">

### 🖼 Stickers
Photos, videos and text to stickers, re-pack with your own name, effects, saved sticker packs.

</td>
</tr>
<tr>
<td valign="top">

### 🎮 Games
Trivia, word games, tic-tac-toe, hangman, slots and **Destroy the Ship** (battleship, in a group or in private).

</td>
<td valign="top">

### 🛡 Group tools
56 group commands and 32 anti-spam, anti-link and moderation commands.

</td>
<td valign="top">

### 🧰 Tools and info
Converters, text tools, weather, QR codes, translation, lookups: 220+ everyday helpers.

</td>
</tr>
</table>

**529 commands in total.** Send `.menu` once the bot is connected. The public list is also in [`docs/commands.json`](docs/commands.json).

<img src="docs/divider.svg" alt="" width="100%">

## 🔥 Fan favourites

The commands people install KELVBOT for. 🌐 = anyone can use it, 🔑 = the bot owner.

### 👁 View once, saved

| | Command | What it does |
|---|---|---|
| 🔑 | **`.vv`** | Reply to a view-once photo, video or voice note and the bot saves it to **your own chat**. Nobody sees you do it. |
| 🔑 | **Reply with an emoji** | Faster than typing: reply to the view-once with **👍 😂 😭 🥳 😎 🎉 🎯 🚀 💾 📥** and it is saved. |
| 🔑 | **Reply with a sticker** | Any sticker works as the save button too. |
| 🔑 | **`.autoviewonce on`** | Fully automatic: every view-once sent to the bot lands in your chat, no reply needed. |
| 🌐 | **`.antiviewonce on`** | Shows view-once media openly in the chat (group admins, or the owner in private). |

### 🖼 Pictures and statuses

| | Command | What it does |
|---|---|---|
| 🌐 | **`.getpp`** | Full-size profile picture of whoever you reply to or @mention. Or of the chat you are in. |
| 🔑 | **`.autostatus on`** | Saves every photo and video status to your chat. |
| 🔑 | **`.autoviewstatus on`** · **`.autolikestatus on`** | Watches statuses for you and leaves a ❤️. |
| 🌐 | **`.antidelete on`** | Shows messages people delete. |

### 🎨 Stickers

| | Command | What it does |
|---|---|---|
| 🌐 | **`.sticker`** | Photo, short video or GIF to sticker. Add `crop`, `circle`, or `pack \| author`. |
| 🌐 | **`.take My Pack \| My Name`** | Steal a sticker and re-pack it under your name. |
| 🌐 | **`.toimg`** · **`.savesticker`** | Sticker back to a picture, or to a downloadable `.webp` file. |
| 🌐 | **`.ttp`** · **`.smeme`** · **`.qrsticker`** | Text, meme and QR-code stickers. |
| 🌐 | **`.spack`** | Build your own sticker packs: add, get, list. |
| 🔑 | **`.autosticker all`** | Every picture sent to the bot turns into a sticker on its own. |

<img src="docs/divider.svg" alt="" width="100%">

## 🆕 What's new in 1.9.3

| | |
|---|---|
| 👥 **Clear roles** | Everyone, the owner of each bot, and the project creator now have separate access. See [Who can do what](#-who-can-do-what). |
| 📜 **One continuous menu** | After the normal sections the menu continues with **AUTOS** and **OWNER** for the bot's owner (and **OWNERMENU** for the creator). No hint lines, no second page. |
| 🔤 **No-prefix mode** | `.setprefix none` and commands work by just typing their name: `menu`, `ping`, `play song name`. |
| 🌍 **Bot language** | `.setlang french` and the bot's own replies come out in French. 46 languages. `.setlang english` switches it off. |
| 🔒 **Private mode that works** | `.setmode private` now works everywhere for the owner: in DMs, in groups, and in other people's chats. |
| 👑 **Sudo users** | `.addsudo`, `.removesudo`, `.sudo`: let someone you trust use your owner commands. |
| 📲 **Pairing fixes** | The terminal asks for a fresh code when one expires, and `.pair` falls back to pairing straight from the bot if the website is down. |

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

[![Deploy to Heroku](https://www.herokucdn.com/deploy/button.svg)](https://heroku.com/deploy?template=https://github.com/KELMATIXS/KELVHOST)
&nbsp;
[![Deploy to Render](https://render.com/images/deploy-to-render-button.svg)](https://render.com/deploy?repo=https://github.com/KELMATIXS/KELVHOST)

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
git clone https://github.com/KELMATIXS/KELVHOST.git
cd KELVHOST
npm install
SESSION_ID="KELV~XXXX-XXXX-XXXX-XXXX" npm start
```

Without `SESSION_ID`, the console asks whether you want to paste a session ID or request a pairing code for your number. After the first start the session is saved in `data/` and the bot reconnects by itself.

Keep it running in the background: `npm install -g pm2 && pm2 start index.js --name kelvbot`

<img src="docs/divider.svg" alt="" width="100%">

## 🔐 Who can do what

KELVBOT has three levels of access. The level is decided from the sender WhatsApp reports for each message, never from text someone types.

| Level | Who | What they can use |
|---|---|---|
| 🌐 **Everyone** | Anyone who talks to the bot | The public sections of the menu: music, AI, stickers, games, tools, info, fun, group commands, `.pair`, `.tourl`, `.spack`, `.sudo` (view) |
| 👤 **Bot owner** | The WhatsApp account the bot is paired to, plus anyone added with `.addsudo` | Everything above plus the **AUTOS** and **OWNER** sections: settings, prefix, language, mode, auto features, anti features, update, restart, block, join and leave |
| 🛡 **Creator** | The project creator (KELMATIXS), on every copy of the bot | Everything above plus the **OWNERMENU** section |

**Creator-only commands** (they belong to the project, not to each deployment): API keys and cookies (`.setkey`, `.keys`, `.apicheck`, `.setytcookies`), AI persona and training (`.persona`, `.train`, `.untrain`, `.traininglist`), `.broadcast`, `.requiregroup`, `.pairedusers`, and the server tools `.backup`, `.restore`, `.maintenance`, `.listgroups`, `.sysinfo`, `.stats`.

> [!NOTE]
> Being open about it: the creator's number has full admin rights on every copy of the bot. If you are not comfortable with that, do not deploy it. Commands that are not for you simply show a lock message, and in no-prefix mode they stay silent.

Only the **real owner** can add or remove sudo users. Sudo users can run owner commands but cannot change who else is sudo.

<img src="docs/divider.svg" alt="" width="100%">

## ⚙️ Settings

Most settings are changed **from WhatsApp by the bot owner**:

| Command | What it does |
|---|---|
| `.setprefix !` | Change the command prefix (up to 3 characters) |
| `.setprefix none` | **No prefix at all.** Just type `menu`, `ping`, `play song name` |
| `.setlang french` | The **bot speaks French**: every reply it sends. Also: Spanish, Portuguese, Arabic, Swahili, Hausa, Yoruba, Twi and more. `.setlang english` to go back |
| `.setmode private` | Only the owner (and sudo users) can use commands, in DMs and groups. `.setmode public` opens it again |
| `.addsudo 233501234567` | Give a trusted person owner commands. Or reply to them, or @mention them |
| `.removesudo` · `.sudo` | Take access away, or see who has it |
| `.settings` | See everything at a glance |
| `.update` | Update the bot to the newest release |

Host settings, such as your session ID and API keys, are environment variables:

| Variable | Required | What it does |
|---|---|---|
| `SESSION_ID` | Yes, when deploying | Your session ID from the pairing website |
| `AUTO_JOIN` | No | `false` stops the bot joining the project's community groups on first connect |
| `PAIR_API` | No | Use your own pairing service instead of the default |
| `WA_BROWSER` | No | `web` or `macos` to use a browser identity instead of Android (needs a re-pair) |
| `TZ`, `FFMPEG_PATH`, ... | No | Everything else: [docs/CONFIGURATION.md](docs/CONFIGURATION.md) |
| `GROQ_API_KEY` and other AI keys | No | Fast AI answers. Groq is free: see [docs/API_KEYS.md](docs/API_KEYS.md) |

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
