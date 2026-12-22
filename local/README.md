# local/

Per-machine runtime data for sitecraft. Everything else in this folder is git-ignored (see `../.gitignore`) — this file is the only thing here that's tracked, so the folder exists on a fresh clone and explains itself.

- `lessons.md` — permanent, across every client (seeded from `../lessons.md` on first run)
- `rate-card.md` — your prices; the lead asks for them on the first quote if this is missing
- `signins.md` — which sites you're signed in to, never passwords (seeded from `../skills/sitecraft/templates/signins.md`)

Never commit real prices or sign-in state to GitHub — that's the whole reason this folder is git-ignored instead of living in `skills/` or `vendor/`.
