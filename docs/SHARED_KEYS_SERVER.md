# Shared keys service (add this to the KELV pair service)

Paired bots read your API keys from `GET <pair-service>/api/bot/shared-keys`; your own bot uploads them with `POST` (sent automatically after `.setkey`, `.setytcookies` and every 30 minutes).

**On your bot** send `.setkey sharedtoken <long random secret>` (same value as `SHARED_KEYS_TOKEN` on the service; a host variable `SHARED_KEYS_TOKEN` also works). Without it nothing is shared.

## Contract
- `GET /api/bot/shared-keys` (header `x-bot-number`) -> `{"keys": {"youtubeKey": "...", "ytApi": "..."}, "cookies": "", "cookiesStamp": ""}`
- `POST /api/bot/shared-keys` (header `Authorization: Bearer <SHARED_KEYS_TOKEN>`, same JSON body) -> `{"ok": true}`

## FastAPI example (adapt `load`/`save` to your Postgres layer)
```python
import os, hmac
from fastapi import Header, HTTPException, Request

TOKEN = os.environ["SHARED_KEYS_TOKEN"]

@app.get("/api/bot/shared-keys")
async def get_keys(x_bot_number: str = Header("")):
    # Recommended: only answer numbers that paired through this service
    # if not await is_paired(x_bot_number): raise HTTPException(403)
    return await load() or {"keys": {}, "cookies": "", "cookiesStamp": ""}

@app.post("/api/bot/shared-keys")
async def put_keys(req: Request, authorization: str = Header("")):
    if not hmac.compare_digest(authorization, f"Bearer {TOKEN}"):
        raise HTTPException(401)
    await save(await req.json())
    return {"ok": True}
```
Any other host works too: set `SHARED_KEYS_URL` on the bots to a URL that returns the same JSON.

Note: a bot runs on its owner's host, so anyone running one can technically read the keys it uses. Use keys you can rotate or rate-limit.
