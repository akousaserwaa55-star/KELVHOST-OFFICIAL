# API keys and YouTube setup

You only need this if you want the best results. The bot already works without any key (it uses free fallbacks), but a YouTube key and a working downloader make `.play` much more accurate.

**Two ways to set a key. Use either one.**

1. **In WhatsApp (easiest):** send `.setkey <name> <value>` from the owner number. The bot deletes your message so the key is not left in the chat.
2. **On your host:** add an environment variable (Pterodactyl: *Startup* tab, *Variables*). Restart the bot after.

| What | `.setkey` name | Host variable | Needed for |
|---|---|---|---|
| YouTube Data API key | `youtube` | `YOUTUBE_API_KEY` | accurate YouTube search (`.play`, `.yts`, `.ytmp3`) |
| Downloader address (cobalt) | `cobalt` | `COBALT_API_URL` | downloading YouTube / Instagram / X / Facebook |
| Downloader key | `cobaltkey` | `COBALT_API_KEY` | only if your downloader asks for one |
| Gemini key | `gemini` | `GEMINI_API_KEY` | `.ai` and `.describe` (free) |
| Groq key | `groq` | `GROQ_API_KEY` | `.ai` (free, very fast) |
| Cerebras key | `cerebras` | `CEREBRAS_API_KEY` | `.ai` (free, very fast) |
| Mistral key | `mistral` | `MISTRAL_API_KEY` | `.ai` (free tier) |
| OpenRouter key | `openrouter` | `OPENROUTER_API_KEY` | `.ai` (free models) |
| Any OpenAI-compatible AI | `aiapi` + `aiapikey` + `aimodel` | `AI_API_URL`, `AI_API_KEY`, `AI_API_MODEL` | `.ai`, chatbot, all AI tools |
| OpenAI key | `openai` | `OPENAI_API_KEY` | `.ai` (paid) |
| Download API (plug-in) | `playapi` | `PLAY_API_URL` | `.play`, `.spotify`, `.ytmp3` through any web API that downloads for you (see below) |
| Proxy for yt-dlp | `proxy` | `YTDLP_PROXY` | when YouTube blocks your host IP (see below) |
| remove.bg key | `removebg` | `REMOVEBG_API_KEY` | `.removebg` (free 50/month) |

`.keys` shows what is set. `.apicheck` tests every service and tells you what is failing and why. **Run `.apicheck` after changing anything.**

---

## 1. YouTube Data API key (search)

This makes the bot find the right video. It does **not** download anything by itself, Google does not allow that. Downloads are step 2.

1. Go to <https://console.cloud.google.com> and sign in with any Google account.
2. Top bar, project picker, **New project**. Name it `kelvbot`, **Create**.
3. Menu, **APIs & Services**, **Library**. Search **YouTube Data API v3**, open it, press **Enable**.
4. **APIs & Services**, **Credentials**, **Create credentials**, **API key**. Copy the key (starts with `AIza`).
5. Click the key, under **API restrictions** choose *Restrict key* and tick **YouTube Data API v3**, then Save. Do not add an IP restriction unless your host has a fixed IP.
6. In WhatsApp: `.setkey youtube AIzaSy...`

The free quota is 10,000 units a day. One search costs about 100, so roughly 100 song searches a day. The bot remembers results for 10 minutes, so repeats cost nothing. If you run out, it falls back to scraping automatically.

If `.apicheck` says the key was rejected: the API was not enabled (step 3), or the key is restricted to something else (step 5).

## 2. Downloads: pick ONE of these

### Option A: your own cobalt downloader (recommended — works on locked-down hosts too, including Pterodactyl)

Cobalt (<https://github.com/imputnet/cobalt>) is an open-source downloader with an API. The public `api.cobalt.tools` is **not open to bots**, so you need your own or one a friend shares. This doesn't run anything on your own bot's host, so it isn't affected by a host that blocks outbound downloads or won't let you execute binaries.

1. Run cobalt with Docker on any server (its README has the compose file), or use a free host (Render, Railway, Suga, etc).
2. `.setkey cobalt https://your-cobalt.example.com`
3. If you turned on API-key auth: `.setkey cobaltkey YOUR_KEY`

### Option B: yt-dlp (works well on hosts that allow it to run — VPS/Docker you control; often does NOT work on Pterodactyl)

The bot tries to download **yt-dlp** by itself on the first start (Linux hosts, into `data/bin`). `.apicheck` shows `yt-dlp ✅`.

**On Pterodactyl specifically:** many node "eggs" run outbound downloads or exec permissions restricted enough that this auto-install fails — `.apicheck` will say so plainly now instead of a generic "not installed". That's fine: yt-dlp is **optional**. If you have cobalt (Option A) and/or a YouTube Data API key set, search/play/download all keep working without it. If you still want yt-dlp specifically:
- Ask whoever manages the panel/node to pre-install a `yt-dlp` binary where the bot can execute it, then point the bot at it with `.setkey` isn't used for this — instead set the host variable `YTDLP_PATH` to its full path.
- Or manually place a correct-architecture static `yt-dlp` binary at `data/bin/yt-dlp` (upload via the file manager) and make sure it's executable (`chmod +x data/bin/yt-dlp` in the console, if your panel allows a console).
- Set `YTDLP_AUTOINSTALL=0` to stop the bot from repeatedly trying to download it on a host where that never works.

**If it says "YouTube wants a sign-in from this server"** (only relevant once yt-dlp itself is running): fix it with cookies:

1. Make or use a **spare Google account** (not your main one).
2. On a computer, open a **private / incognito window**, sign in to YouTube, then in the same tab open `https://www.youtube.com/robots.txt`.
3. Install the browser extension **Get cookies.txt LOCALLY**, export cookies for `youtube.com` as `cookies.txt`.
4. **Close the private window** (this stops YouTube from rotating the cookies).
5. Send `cookies.txt` to the bot chat as a *document*, then **reply to it** with `.setytcookies`. Delete the file from the chat afterwards.
6. `.apicheck` should now show `yt-dlp ✅ ... + cookies`.

Cookies expire after a while. If downloads stop working again, repeat the steps.

**Still blocked after cookies?** The bot tries several YouTube clients by itself (android_vr first, which usually needs no sign-in). If your host's IP is on YouTube's block list, the one sure fix is a proxy on a home/residential IP: `.setkey proxy http://user:pass@host:port` (or variable `YTDLP_PROXY`).

**Plug-in download API:** some bots send the YouTube link to a web API that does the downloading on ITS server, so your host's blocked IP/permissions don't matter — similar idea to cobalt. If you know such an API, set it with `{url}` where the YouTube link goes: `.setkey playapi https://host/ytmp3?url={url}`. Other placeholders: `{id}` (video id) and `{q}` (song name). Several APIs: put a space between them, the bot tries each in order.

### Option C: nothing

`.play` still tries Audius, and `.tiktok` works with no setup. YouTube downloads (`.ytmp3`, `.ytmp4`, `.dl`) need A or B.

---

## 3. AI keys

`.ai`, `.imagine`, `.summarize` and the other AI commands work with **no key** using a free shared service, but that service can be slow or change without notice. A free key is more reliable:

- **Gemini (free):** <https://aistudio.google.com/apikey>, **Create API key**, then `.setkey gemini KEY`. Also unlocks `.describe` (the AI looks at a picture).
- **Groq (free):** <https://console.groq.com/keys>, **Create API key**, then `.setkey groq KEY`.
- **OpenAI (paid):** <https://platform.openai.com/api-keys>, then `.setkey openai KEY`.

The bot uses Gemini, then Groq, then OpenAI, then the free service, whichever has a key. Models can be changed in `data/config.json` (`geminiModel`, `groqModel`, `openaiModel`) if a provider retires one.

## 4. Other keys

- **remove.bg:** <https://www.remove.bg/api>, then `.setkey removebg KEY`.
- **OCR** (`.ocr`): works with a shared demo key. For heavy use get a free key at <https://ocr.space/ocrapi/freekey> and `.setkey ocr KEY`.

## Safety

Keys are saved in `data/config.json` on your host. Do not share that file or your session folder. Only the owner can use `.setkey`.

---

## AI says "402" or "payment required"

The free shared AI the bot used when no key was set now asks for payment, so it can no longer answer. The fix is free and takes a minute: get a Groq key at <https://console.groq.com/keys>, then DM the bot `.setkey groq YOUR_KEY`. Several keys can be set together: the bot asks the fastest one first and starts the next one automatically if it is slow, so answers stay quick.
