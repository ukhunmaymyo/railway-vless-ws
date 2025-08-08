# railway-vless-ws

This repo runs Xray-core with VLESS + WebSocket + TLS on Railway.

## Setup

1. Deploy this repo to Railway from GitHub.

2. Set environment variable `UUID` (default is included).

3. After deploy, get Railway URL, e.g. `https://myvless-backend.up.railway.app`

4. Setup Cloudflare Worker as relay with the backend URL.

## Cloudflare Worker sample

```javascript
const UUID = "bb5ee4d8-fa74-4b74-8a9c-c4737b5dbb21";
const BACKEND = "https://myvless-backend.up.railway.app";
const WS_PATH = "/ws";

export default {
  async fetch(request) {
    const url = new URL(request.url);
    if (url.pathname === WS_PATH && request.headers.get("Upgrade") === "websocket") {
      return await fetch(BACKEND + WS_PATH, request);
    }
    return new Response("VLESS Worker relay active", { status: 200 });
  }
}
