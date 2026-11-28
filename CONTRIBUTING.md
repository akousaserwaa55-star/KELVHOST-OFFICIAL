# Contributing

Thanks for helping! Bug reports, ideas and pull requests are welcome.

## Set up

```bash
git clone https://github.com/kelmatixs/KELVHOST-OFFICIAL.git && cd KELVHOST
npm install
npm run check      # syntax, command format and the owner-only menu check
npm start
```

Needs Node.js 20+.

## Where things are

| Folder | Contents |
|---|---|
| `src/commands/` | Commands, grouped in `cmd-*.js` files (loaded in file-name order) |
| `src/lib/` | Shared helpers: `net.js` (web requests), `ai.js`, `media.js`, `menu.js`, `guards.js`, ... |
| `src/core/` | Connection, message handler, registry, settings, updater |
| `scripts/` | `check.js`, `export-commands.js`, `obfuscate.js` |

## Writing a command

A command file exports a list. Each command is an object:

```js
module.exports = [
  {
    name: 'hello',                 // lowercase letters, digits, - or _
    aliases: ['hi'],               // optional extra names
    cat: 'Fun',                    // the menu section
    desc: 'Say hello: hello Kofi', // shown in .menu hello
    owner: false,                  // true = only the owner can see or use it
    async run(ctx) {
      await ctx.reply(`Hello ${ctx.text || ctx.pushName}!`);
    }
  }
];
```

`ctx` gives you `text`, `args`, `jid`, `sender`, `pushName`, `isOwner`, `isGroup`, `cfg.get()` (settings), `reply(text)`, `send(content)` (any WhatsApp message content), `groupMeta()` and the raw `sock` and `msg`.

## Rules

- **Anything that changes settings, files, keys, the account or other chats must be `owner: true`.** Group-admin commands must check that the sender is an admin.
- Never print or store secrets, and never hard-code a personal number.
- Do not reuse an existing command or alias name. Names must be unique: when two files use the same name the later file silently wins.
- Keep replies short and phone-friendly. Follow the style of the existing commands.
- Do not remove or change the credit in `src/core/credit.js` (see the license).
- Run `npm run check` before you open a pull request.

## Releasing (maintainers)

`.update` installs the newest **published GitHub release**. Bump `version` in `package.json`, run `npm run export:commands` to refresh `docs/commands.json`, then create a release. If you want a ready-to-use ZIP, attach it as a release asset; otherwise GitHub's source ZIP is used. `npm run build:obfuscate` writes an obfuscated copy to `dist/`.
