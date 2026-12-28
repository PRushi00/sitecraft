# sitecraft

A Claude Code team that builds websites for paying clients. It goes from the client's brief and the quote to a launched site that is handed over to the client, with everything in their name.

- **Backbone:** [10x-Team](https://github.com/Jaan-Mustafa/10x-Team)'s 12-role process: phases 0–6, `.10x/` state, ADRs, hard gates.
- **Craft:** `claude-build-playbook` for every design and build decision.
- **Taste:** design, motion and 3D skills loaded per phase ([skill-map](skills/sitecraft/skill-map.md)), including Emil Kowalski's animation pack.
- **Client layer:**
  - Five gates. Only **G1 scope & quote** and **G5 launch & handover** wait for you; G2–G4 notify your phone and keep going.
  - 2 revision rounds, change requests for anything beyond them.
  - One build, then a full handover: no care plan, and later work is a new quote.
- **Build check:** once the whole site is built, it stops and asks whether the design is good before any bug-fixing starts — so Verify never runs against a design that's about to change.
- **Nothing is self-reviewed:** `site-critic` (design, fresh context), `site-qa` (testing; the only one that marks bugs VERIFIED), `site-bugfix` (fixes) and `site-router` (owns navigation end to end — the route map, every link, redirects from old URLs).

Why each rule exists: [DECISIONS.md](DECISIONS.md).

## Start it

In the Claude desktop app (the agents need its built-in browser), open a session and type:

> /sitecraft

What to type:

| | |
|---|---|
| `/sitecraft new` + the brief | A new client. Starts at the brief and quote. |
| `/sitecraft in progress ~/path/to/project` | A client job already underway. It reads what exists, asks what's already agreed, tests the current site, and starts at the phase that matches what works. |
| `/sitecraft` inside a client folder | Resumes from `.10x/status.md` |

Each new client gets its own folder and private repo (`~/dev/clients/<slug>`, `client-<slug>`). The lead turns on Remote Control and keep-awake for the build. `/sitecraft:sitecraft` works too; `/sitecraft` is the short starter that `install-vendor.sh` installs.

## Install on a new machine

```bash
git clone https://github.com/PRushi00/sitecraft ~/.claude/sitecraft-team
bash ~/.claude/sitecraft-team/scripts/install-vendor.sh                  # /sitecraft starter, Emil's pack and cutaway into ~/.claude/skills (never overwrites)
claude plugin marketplace add ~/.claude/sitecraft-team
claude plugin install sitecraft@sitecraft
bash ~/.claude/sitecraft-team/skills/sitecraft/scripts/check-skills.sh  # every line should say ok
```

A sibling of `~/.claude/agents` (squad13's own repo root), not inside it — each team keeps its own repo. Not `~/.claude/sitecraft`: that path is reserved for the per-machine runtime files below (`lessons.md`, `rate-card.md`, `signins.md`), not the repo.

You'll also need:
- the **10x-Team** plugin
- your own skills from `PRushi00/claude-skills`
- the Vercel MCP, the built-in browser and the chrome-devtools MCP

Figma, motionsites, domain-aware-threejs, Neon, and Framer or Floot are used when a project needs them.

**Browsers and sign-ins.**
- The agents use Claude's built-in browser for everything they click.
- Your Opera GX, through the Opera connector, is used for real-browser render checks. Never Chrome.
- At the start of a job, the lead asks you once to sign in to every site it needs, in the browser pane. The pane keeps those sessions, so later sessions only ask again if one expires.
- `~/.claude/sitecraft-team/local/signins.md` lists which sites you're signed in to. It never holds passwords; Claude never types or stores them.

## Layout

```
.claude-plugin/           plugin.json, marketplace.json
skills/sitecraft/
  SKILL.md                the lead: precedence, 10x overrides, gates, quote terms, hosting & handover, done-definition
  skill-map.md            10x phase → roles → skills → agents/MCPs → state files
  templates/              client-brief (questionnaire), launch-checklist, handover (client-facing)
  scripts/                check-skills.sh (connection check), test-check-skills.sh
agents/                   site-critic, site-qa, site-bugfix, site-router
vendor/
  emil-skills/            Emil Kowalski's pack, 18 skills plus his apple-design (MIT, see its LICENSE)
  cutaway/                Nyxera0x's cutaway, built on whaleyxbt/claude-motion (MIT; samples CC0)
  open-seo/               12 end-user OpenSEO skills (MIT); needs the openseo MCP, sign-in + credits
  scrapling/              scrapling-official, Scrapling's agent skill (BSD-3); needs python3 + pip/uv
  marketingskills/        19 of Corey Haines' 52 skills (MIT) — the ones a one-time build uses
  claudedesignskills/     15 skills with no local equivalent (R3F, Babylon.js, PlayCanvas, A-Frame,
                           Pixi.js, anime.js, Barba, AOS, react-spring, Rive, Spline, Substance 3D,
                           Blender pipeline, animated-component-libraries, web3d-integration-patterns)
                           (MIT). threejs-webgl, gsap-scrolltrigger and locomotive-scroll skipped —
                           true duplicates of skills already here.
  ui-ux-pro-max/           its core skill + 18 data files: a searchable palette/typography/UX-guideline
                           lookup (MIT). design/brand/design-system/ui-styling sub-skills skipped.
  unslop/                 Damir Sokolovsky's visual-slop fixer, for a site that already looks
                           AI-generated (CC BY 4.0 — keep the credit in any copy or adaptation)
  never-write-like-this/  the writing rules for all website text (CC BY-SA 4.0, from Wikipedia's
                           "Signs of AI writing")
starter/SKILL.md          the /sitecraft start command (a user skill, like /hackathon)
scripts/install-vendor.sh copies starter/ and vendor/ into ~/.claude/skills
DECISIONS.md              the decision log
lessons.md                seed for local/lessons.md (permanent, across clients)
local/                    per-machine runtime data, git-ignored (see local/README.md)
```

`vendor/` isn't loaded as plugin skills, so nothing gets loaded twice. The installer puts the skills in `~/.claude/skills`.

One repo, like squad13's. Its runtime data lives inside it at `local/` (`lessons.md`, `rate-card.md`, `signins.md`) but is git-ignored, so it's on this machine only and never reaches GitHub:
- `local/lessons.md`
- `local/rate-card.md`: your prices. The lead asks for them on the first quote.

## Credits

- Emil Kowalski's skills pack (aiforui.dev), MIT.
- cutaway by Nyxera0x, built on whaleyxbt/claude-motion, MIT. Its sound samples are CC0, listed in `vendor/cutaway/sfx/samples/SOURCES.md`.
- 10x-Team by Md Rizabul, MIT. It's installed as its own plugin, not vendored.
- OpenSEO by Ben Senescu, MIT. Its skills are a client to the hosted `app.openseo.so` MCP.
- Scrapling by Karim Shoair, BSD-3.
- marketingskills by Corey Haines, MIT.
- The 15 new claudedesignskills skills (Claude Design Skillstack), MIT.
- ui-ux-pro-max (Next Level Builder), MIT.
- unslop by Damir Sokolovsky ([@heydamir](https://x.com/heydamir)), CC BY 4.0 — its credit must travel with any copy or adaptation.
- never-write-like-this ([PRushi00/never-write-like-this](https://github.com/PRushi00/never-write-like-this)), adapted from Wikipedia's "Signs of AI writing", CC BY-SA 4.0. Its licence file travels with it.
- The Sanzo Wada color-combination reference (`~/.claude/skills/design-loop/references/`) is the `mattdesl/dictionary-of-colour-combinations` dataset, MIT, built on digitization by Dain M. Blodorn Kim.
