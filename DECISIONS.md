# sitecraft decision log

Every rule in `skills/sitecraft/SKILL.md` traces back to a line here. New decisions are added at the bottom, with their date.

| Date | Decision |
|---|---|
| 2026-11-26 | **Backbone: 10x-Team.** Its 12-role process, `.10x/` state, ADRs and hard gates govern the process. Nandan chose it over a single orchestrator skill and over a lead with a small team. |
| 2026-11-26 | **Craft: claude-build-playbook, as written.** sitecraft overrides only the known conflicts: `.10x/` is the only state (no PROJECT_STATE.md), questions are grouped once a brief exists, and a marketing site is 10x "Medium". |
| 2026-11-26 | **Packaging: a plugin repo, `PRushi00/sitecraft` (private).** It doesn't touch squad13's `~/.claude/agents` repo. It's installed from the local folder, so edits take effect without reinstalling. |
| 2026-11-26 | **Nothing is self-reviewed.** 10x's role switching would mean the builder grades itself. So `site-critic` reviews design in a fresh context, `site-qa` tests (and is the only one that marks bugs VERIFIED), and `site-bugfix` fixes. The rules are adapted from squad13's qa-agent and bugfix-agent. |
| 2026-11-26 | **Gates: only G1 (scope and quote) and G5 (launch and handover) stop for Nandan.** G2 direction, G3 slice and G4 preview auto-advance: write the pack, send a push notification, keep building. Client feedback comes in later as revision rounds. Autonomous from G1 to G5. |
| 2026-11-26 | **Updates: push notifications, keep-awake and Remote Control.** No status page. Notifications go out only for waiting on Nandan, a G2–G4 pack being ready, or a Critical bug. |
| 2026-11-26 | **Hosting: Nandan's Vercel team (and Neon org) during the build.** Everything transfers to the client at G5: domain, Vercel project, Neon project, analytics, form inbox and code. |
| 2026-11-26 | **Business model: one build, then a full handover.** No care plan and no included maintenance; any later change is a new, separately quoted job. A CMS is added only when the client asks to edit content themselves, and it's quoted at G1. |
| 2026-11-26 | **2 revision rounds** in every quote. A third is a change request. |
| 2026-11-26 | **Clients are mixed: no default track.** The lead picks the playbook §2 track from each brief. |
| 2026-11-26 | **Prices are never invented.** They come from `~/.claude/sitecraft/rate-card.md`, and the lead asks once if it's missing. |
| 2026-11-26 | **Free first** for anything that costs money (from squad13). Paid needs Nandan's yes and a cap at the provider. |
| 2026-11-26 | **Emil Kowalski's pack:** 18 skills added, `write-swift` skipped (native iOS). His `apple-design` replaced Nandan's: they differed in 5 places and his has corrections. The old copy is in `~/.claude/backups/`. All of it is vendored under `vendor/emil-skills` (MIT). |
| 2026-11-26 | **cutaway: an opt-in add-on.** It's offered only when a brief has a product image and wants a 3D showcase. Its own still-approval gate does stop for Nandan. It's vendored under `vendor/cutaway` (MIT; samples CC0). |
| 2026-11-26 | **`/sitecraft` start command:** a user skill in `starter/` (the same pattern as `/hackathon`) that loads the plugin's `sitecraft:sitecraft`. It's installed by `scripts/install-vendor.sh`. Plugin skills alone only answer to `/sitecraft:sitecraft`. |
| 2026-11-26 | **Three start modes:** new client, project in progress, and resume (`.10x/` exists). In progress means: leave what works alone, run Discovery, record what was agreed earlier (G1 isn't re-run for work already sold), baseline with `site-qa` and `site-critic`, start at the phase that matches what actually works, and keep hosting that's already in the client's name. Platforms sitecraft can't drive (WordPress, Wix, Squarespace, Webflow, Shopify) are flagged, and it stops or offers a rebuild. |
| 2026-11-26 | **Third-party prompt packs stay local.** They're at `~/.claude/skills/domain-aware-threejs/prompts/`, used as patterns only, and never committed. |
| 2026-11-26 | **Browser access.** The built-in browser is the default, with full click and type. Nandan's Opera GX, through the Opera connector, is the real-browser route: render checks only, because it can't click or type, and only the project's own tabs. Never Google Chrome. chrome-devtools is for measurements only. All three agents carry the Opera tools. |
| 2026-11-26 | **One-time sign-in.** At Start, the lead checks every login-only site the job needs and asks Nandan once, for all of them. He signs in himself in the browser pane, or imports Opera GX cookies for that domain only. The sessions persist, and `~/.claude/sitecraft/signins.md` records which sites (never secrets), so later sessions re-check silently and only ask when one has actually expired. Claude never types or stores passwords, keys or codes. The client site's own test logins are made on the local dev server and kept in git-ignored files. Being signed in doesn't widen any gate. |
| 2026-11-26 | **Vendored packs live in `vendor/`, not `skills/`,** so the plugin doesn't load a second copy of every skill. `scripts/install-vendor.sh` copies any missing ones into `~/.claude/skills` and never overwrites. |
