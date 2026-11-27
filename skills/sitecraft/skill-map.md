# sitecraft skill map

Which skills each 10x-Team phase loads for a client site. Load only what the track needs (playbook §2): most client sites are **Track A**, so leave the 3D and scroll rows out unless the ADR picked Track B or D. Read each skill's own SKILL.md; don't assume command names from this table.

`scripts/check-skills.sh` checks every backticked name in a table row below. Write only skill names in backticks here. Agents and MCPs go in plain text.

## By phase

| 10x phase | Roles | Skills | MCPs / agents | Writes |
|---|---|---|---|---|
| 0 Brainstorm | all | `be-ambitious`, `10x-team`, `claude-build-playbook`, `pitch-psychologist` (the visitor's objections and what convinces them; feeds the copy and the hero) | none | specs/, client/brief.md |
| 1 Strategy | CTO, PM | `competitive-brief` (2–4 competitor sites), `seo` (page and keyword map), `proposal-builder` (quote draft) | firecrawl (competitor pages) | cto/, product-manager/ (sitemap, content inventory, success metric), client/quote.md |
| 2 Design | Architect, Staff | `hallmark`, `apple-design`, `taste`, `emil-design-eng`, `design-teardown`, `design-reference`, `motionsites-web-builder`, `pick-ui-library`, `figma-generate-design`, `figma-use` | motionsites, Figma, A1 Gallery (sign-in) | adrs/ (stack, medium, CMS), architect/, tokens file |
| 3 Planning | EM, Senior | `archify` (only for sites with a backend) | site-router agent (lays out the full route map before build) | engineering-manager/ (tasks, highest-risk slice first), asset manifest, routes.md |
| 4 Build: code | SDE, Senior | `ponytail`, `react-best-practices`, `nextjs-turbopack`, `typescript-patterns`, `tdd-workflow` (logic only) | Vercel (preview) | sde/ |
| 4 Build: motion | SDE | `animate`, `choreograph`, `gestures`, `mobile-native`, `animation-vocabulary`, `gsap-scrolltrigger`, `gsap-react`, `ask-sonner` (only if toasts) | none | sde/ |
| 4 Build: 3D/scroll (Track B/D only) | SDE | `domain-aware-threejs`, `threejs-fundamentals`, `threejs-animation`, `threejs-interaction`, `threejs-loaders`, `threejs-postprocessing`, `threejs-shaders`, `shaders`, `scroll-craft`, `scroll-cinematic`, `scroll-film-studio` | domain-aware-threejs | sde/ |
| 4 Build: add-on (opt-in) | SDE | `cutaway` | none | sde/ |
| 4 Build: content | SDE, PM | `slopmonster`, `ux-copy`, `prototype` (when the client must choose between 2–3 versions of a section) | none | sde/ |
| 4 Build: navigation | SDE | — | site-router agent (wires every new link, updates routes.md, in the same commit) | sde/, routes.md |
| 4 Build: data (only with a backend) | DBA, Security | `dba`, `security-engineer`, `security-review` | Neon | dba/, security/ |
| 5 Verify: design | QA | `design-loop`, `design-critique`, `review-animations`, `find-animation-opportunities`, `remove-animations`, `improve-animations`, `animation-performance` | site-critic agent | reviews/ (critic rounds) |
| 5 Verify: function | QA, Security | `break-ui`, `browser-qa`, `verification-loop`, `frontend-a11y`, `accessibility-review`, `seo`, `security-review` | site-qa agent (tests, marks VERIFIED), site-bugfix agent (fixes), site-router agent (audits and fixes navigation bugs); built-in browser, chrome-devtools, Vercel | qa/, security/, reviews/, bug-log.md, routes.md |
| 6 Delivery | DevOps, SRE | `deploy`, `domains`, `env`, `documentation` | Vercel | devops/, sre/, client/handover.md |
| Close | all | `learn-taste` | none | DESIGN.md, lessons |

## Rules for using them

- **One direction.** The Phase 2 skills are inputs to one decision, not competing designs (playbook §4.4). Present one direction at G2.
- **Motion has to earn its place.** Run `animate`'s first question ("should this animate at all?") before adding any motion. Before G4, `site-critic` runs `review-animations`, and `remove-animations` cuts anything without a purpose.
- **Stack default.** Next.js on Vercel. ADR alternatives worth weighing:
  - Framer, if the client will edit layout often and there's no custom logic (needs the Framer MCP connected).
  - Astro, for a static content site.
  - Write the ADR even when the default wins.
- **CMS.** Add one only if the client asked to edit content themselves, and quote it at G1. Otherwise there's none, and later changes are a new job.
- **Cinematic prompt patterns (Track B/D).** `~/.claude/skills/domain-aware-threejs/prompts/` has 32 prompts from third-party packs, one file each. Study the closest one's structure, then write an original brief. Never paste one into client work, and never commit those files. They exist only on Nandan's machine.
- **`animate-expo` and `write-swift`** are native-app skills. They're not used here.
- **Navigation is `site-router`'s job alone.** No agent wires a link the map doesn't define, and no page ships that isn't in the map.
