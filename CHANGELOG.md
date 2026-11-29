# Changelog

## 1.9.3

### Repository
- New folder layout: `src/core`, `src/lib`, `src/commands`, `scripts` and `docs`; only the entry point and deployment files stay in the root.
- README rewritten with a quick start, deploy buttons, settings table and security notes.
- Added `Dockerfile`, `Procfile`, `app.json`, `heroku.yml`, `render.yaml`, `.env.example`, `.gitignore`, `.dockerignore`.
- Added docs: deploy guide, pairing, configuration, troubleshooting. `API_KEYS.md` moved to `docs/`.
- Added `SECURITY.md`, `CONTRIBUTING.md`, issue and pull-request templates and a GitHub Actions check.
- Added `npm run check` (syntax, command format, owner-only menu check) and `npm run export:commands` (public list in `docs/commands.json`, owner-only commands left out).
- Fixed the `build:obfuscate` script, which pointed to a folder that did not exist.
- Removed a stray test file (`abc.m4a`) and the unused `data/config.js` sample that contained a personal phone number.
- After updating from the old layout the bot removes the old files left in the project root.

### Owner-only hardening
- Owner-only commands are now ignored silently for everyone else (no "owner only" reply).
- `.help <command>` no longer describes owner-only commands to other users.
- The AI assistant is no longer told about owner-only commands.
- `AUTO_JOIN=false` lets a deployer skip joining the project's community groups.

### Fixes
- `.ship` started the old love meter instead of the Destroy the Ship game. Now `.ship` with no names (or a number) starts the game, and `.ship Name & Name` is still the love meter.
