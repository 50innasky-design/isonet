# /ISONET license + key-auth server

One self-contained, zero-dependency Node service. It runs the member key
authentication **and** the license checks from `index.js`.

## Deploy it
See **RAILWAY.md** for the full step-by-step (push to GitHub → Railway →
set variables → get your URL). Short version:

1. Push this folder to a **private** GitHub repo.
2. Railway → New Project → Deploy from GitHub repo → pick it.
3. Add the variables from `.env.example` (especially `SIGNING_KEY`,
   `ADMIN_TOKEN`, `OWNER_PASSWORD`, and `DATA_FILE` with a Volume).
4. Generate a domain, open `/health`, then put that URL into the app's
   `config/license.json` → `serverUrl`.

## Important
- `signing-key.pem` is your PRIVATE key. It is git-ignored on purpose.
  Paste its contents into the `SIGNING_KEY` variable on Railway. Use the
  **same** key you already have, or existing license keys stop working.
- Add a Railway **Volume** (mount `/data`, set `DATA_FILE=/data/data.json`)
  so your keys survive redeploys.
