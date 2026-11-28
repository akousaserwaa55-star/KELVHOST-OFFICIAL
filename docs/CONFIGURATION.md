# Configuration

There are two kinds of settings.

## 1. Owner settings (from WhatsApp)

The owner changes these by sending commands to the bot. They are saved in `data/config.json` and survive updates.

| Command | What it changes |
|---|---|
| `.setprefix` | The command prefix (default `.`) |
| `.setbotname`, `.setownername`, `.setownernumber` | Names shown in the menu and messages |
| `.setmenustyle`, `.previewstyle`, `.setmenu`, `.setmenuimage`, `.setmenuvideo` | The look of the menu (11 styles) |
| `.setmode` | `public` (everyone) or `private` (only the owner) |
| `.settings`, `.resetsettings` | Show or reset the settings |
| `.setkey` / `.keys` | Store and check API keys (see [API_KEYS.md](API_KEYS.md)) |
| `.maintenance` | Pause the bot for everyone except the owner |

Send `.menu` as the owner to see every owner command.

## 2. Host settings (environment variables)

Set these on your host (or in `.env` for Docker, see [`.env.example`](../.env.example)). A value set here is used when the same setting is empty in `config.json`.

| Variable | Purpose |
|---|---|
| `SESSION_ID` | Session ID from the pairing website. Only used when no saved session exists |
| `OWNER_NUMBER` | One extra owner number, country code and no plus. The paired account is always the owner |
| `AUTO_JOIN` | `false` = do not join the project's community groups on first connect |
| `TZ` | Time zone, e.g. `Africa/Accra` |
| `WA_BROWSER` | `web` or `macos` to change the linked-device identity (default is Android, which view-once media needs). Changing it needs a new pairing |
| `FFMPEG_PATH` | Use this ffmpeg instead of the bundled one |
| `PAIR_API` | Your own pairing service address (advanced) |
| `GROQ_API_KEY`, `GEMINI_API_KEY`, `CEREBRAS_API_KEY`, `MISTRAL_API_KEY`, `OPENROUTER_API_KEY`, `OPENAI_API_KEY` | AI services. One is enough, see [API_KEYS.md](API_KEYS.md) |
| `AI_API_URL`, `AI_API_KEY`, `AI_API_MODEL` | Any OpenAI-compatible AI service |
| `YOUTUBE_API_KEY`, `COBALT_API_URL`, `COBALT_API_KEY`, `PLAY_API_URL`, `YTDLP_PROXY` | Search and download helpers |
| `REMOVEBG_API_KEY`, `OCR_SPACE_API_KEY` | Background removal and text-from-image tools |
| `YTDLP_PATH`, `YTDLP_AUTOINSTALL`, `DL_MAX_MB`, `DL_MAX_SECONDS`, `DL_BUDGET_MS`, `DL_MIN_FREE_MB` | Download tool location and limits |

## The `data/` folder

Everything the bot creates lives in `data/`: `config.json`, `store.json`, `auth/` (your WhatsApp session), downloaded tools and temporary files. It is git-ignored and is never overwritten by updates. **Back it up** (or use the owner command `.backup`) before moving the bot to another host.

## Plugins

Extra command files placed in `data/plugins/` (a `.js` file that exports a list of commands) are loaded at start-up and survive updates.
