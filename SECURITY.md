# Security policy

## Reporting a vulnerability

Please **do not open a public issue** for a security problem. Use GitHub's private reporting instead:
**Security → Report a vulnerability** on https://github.com/KELMATIXS/KELVHOST/security , and include what you found, how to reproduce it and what it could allow.

Never include a real session ID, API key or the contents of a `data/` folder in a report.

## What counts

- Anyone other than the owner being able to run an owner-only command, see one in a menu or help text, or read settings, keys or the session
- Anything that exposes a session, key or personal number
- Remote code execution or unsafe file access through a command, an update or a plugin

## How the project protects owners

- The **owner** is the paired WhatsApp account, plus an optional `OWNER_NUMBER`. It is decided from the sender WhatsApp reports for each message.
- Owner-only commands (marked `owner: true` in the code) are skipped silently for everyone else, are left out of every menu and help text, and are not described to the AI assistant.
- The project ships **no** hard-coded owner or personal number.
- `data/` (session, settings, keys) and `.env` are git-ignored.
- `npm run check` fails if an owner-only command shows up in a normal user's menu, and runs on every push.

## For people running a bot

- Your **session ID is a password**. Keep it in the host's environment variables only.
- If it leaks: WhatsApp → *Linked devices* → log that device out, then pair again.
- Keep your API keys private as well; `.setkey` should only be used in a private chat with the bot.
- `.update` downloads code from the GitHub releases listed in `src/core/meta.js`. If you fork, point `REPO` and `REPOS` at your own repository.
