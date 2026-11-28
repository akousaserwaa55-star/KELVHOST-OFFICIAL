# Troubleshooting

| What you see | What to do |
|---|---|
| *"A session ID starts with KELV~"* | Copy the whole session ID, including `KELV~` |
| *"That session ID was not found or has expired"* | Pair again on https://kelmatixs.vercel.app to get a fresh ID |
| *"Could not reach the session service"* | The pairing service or your host's internet is down. Try again in a minute |
| Bot is online but ignores commands | Check the prefix (default `.`) and the mode: in `private` mode only the owner is answered |
| Commands work for you but not for friends | The owner may have set the mode to `private` (`.setmode public`) |
| Friends get no reply to a command that works for you | It is probably an owner-only command: those are invisible and silent for everyone else on purpose |
| *"Waiting for this message"* in WhatsApp | The same session is running twice. Stop the other copy |
| Logged out / connection closed for good | WhatsApp ended the session. Pair again and set the new `SESSION_ID` |
| *"ffmpeg is not installed on this host"* | Run `npm install` again, or set `FFMPEG_PATH`. The Docker image already includes ffmpeg |
| Video or music download fails, *"YouTube search is busy"* | Try again, or send the YouTube link. For steadier downloads see the cookies and API options in [API_KEYS.md](API_KEYS.md) |
| AI says *402* or *payment required* | The free shared AI service now asks for payment. Add a free key, e.g. `.setkey groq YOUR_KEY` ([API_KEYS.md](API_KEYS.md)) |
| Settings lost after a restart | Your host wipes files on restart. Mount a persistent disk at `data/` (`/app/data` in Docker) |
| After `.update` the bot does not come back | Press Restart on your host. Check the console for the error |

Still stuck? Open an issue (without secrets): https://github.com/KELMATIXS/KELVHOST/issues , or ask in the [community group](https://chat.whatsapp.com/D1cxu219TR70FRzITua3Eo?s=cl&p=a&iam=2).
