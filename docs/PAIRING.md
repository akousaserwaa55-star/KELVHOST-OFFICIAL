# Getting your session ID

Your **session ID** links the bot to your WhatsApp account. It looks like `KELV~XXXX-XXXX-XXXX-XXXX`.

> ⚠️ **Treat it like a password.** Anyone with it can use your WhatsApp account. Do not paste it into issues, groups or screenshots. If it leaks, open WhatsApp → *Linked devices* and log that device out.

## Option A: the pairing website (recommended for hosting)

1. Go to **https://kelmatixs.vercel.app** and sign in with Google.
2. Open the bot section and enter your WhatsApp number (country code, no plus).
3. In WhatsApp open *Linked devices → Link a device → Link with phone number* and type the code the website shows. A QR code option is also available.
4. Your session ID is sent to your own WhatsApp chat. Copy it.
5. Give it to the bot as the `SESSION_ID` setting on your host. The bot downloads your session when it starts.

## Option B: pair directly in the console

Run the bot without `SESSION_ID`. It asks:

1. *Paste a session ID*, or
2. *Request a pairing code for my number*: type your number, then enter the code in WhatsApp as above.

The session is then saved in the `data/` folder and the bot reconnects by itself.

## Good to know

- The session is only read from `SESSION_ID` when no saved session exists in `data/`.
- On hosts that wipe files on restart (such as Heroku), the session is restored from `SESSION_ID` every time. If the website says the ID expired or was not found, pair again to get a new one.
- If WhatsApp logs the linked device out, pair again.
- Do not run the same session in two places at once: WhatsApp then shows "Waiting for this message".
