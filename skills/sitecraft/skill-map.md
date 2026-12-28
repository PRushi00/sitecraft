# sitecraft skill map

Which skills each 10x-Team phase loads for a client site. Load only what the track needs (playbook §2): most client sites are **Track A**, so leave the 3D and scroll rows out unless the ADR picked Track B or D. Read each skill's own SKILL.md; don't assume command names from this table.

`scripts/check-skills.sh` checks every backticked name in a table row below. Write only skill names in backticks here. Agents and MCPs go in plain text.

## By phase

| 10x phase | Roles | Skills | MCPs / agents | Writes |
|---|---|---|---|---|
| 0 Brainstorm | all | `be-ambitious`, `10x-team`, `claude-build-playbook`, `pitch-psychologist` (the visitor's objections and what convinces them; feeds the copy and the hero), `customer-research` | none | specs/, client/brief.md |
| 1 Strategy | CTO, PM | `competitive-brief`, `competitor-profiling`, `competitors` (comparison/alternative pages, if the client wants them), `content-strategy`, `seo` (page and keyword map), `ai-seo` (AI-answer visibility), `proposal-builder` (quote draft) | firecrawl (competitor pages; `scrapling-official` as its fallback when a competitor site blocks a plain fetch) | cto/, product-manager/ (sitemap, content inventory, success metric), client/quote.md |
| 1 Strategy: OpenSEO (opt-in, needs its own MCP) | CTO, PM | `keyword-research`, `keyword-clustering`, `competitive-landscape`, `competitor-analysis`, `local-seo`, `ai-prompt-research`, `ai-visibility-audit`, `seo-project-setup`, `seo-coach` | openseo MCP (sign-in + credits) | product-manager/ |
| 2 Design | Architect, Staff | `hallmark`, `apple-design`, `taste`, `emil-design-eng`, `design-teardown`, `design-reference`, `motionsites-web-builder`, `pick-ui-library`, `figma-generate-design`, `figma-use`, `ui-ux-pro-max` (searchable palette/typography/UX-guideline lookup, use alongside the others, not instead) | motionsites, Figma, A1 Gallery (sign-in) | adrs/ (stack, medium, CMS), architect/, tokens file |
| 3 Planning | EM, Senior | `archify` (only for sites with a backend), `site-architecture` (feeds the route map; doesn't replace it) | site-router agent (lays out the full route map before build) | engineering-manager/ (tasks, highest-risk slice first), asset manifest, routes.md |
| 4 Build: code | SDE, Senior | `ponytail`, `react-best-practices`, `nextjs-turbopack`, `typescript-patterns`, `tdd-workflow` (logic only) | Vercel (preview) | sde/ |
| 4 Build: motion | SDE | `animate`, `choreograph`, `gestures`, `mobile-native`, `animation-vocabulary`, `gsap-scrolltrigger`, `gsap-react`, `ask-sonner` (only if toasts), `animejs` (SVG/timeline-heavy work GSAP doesn't fit better), `barba-js` (page transitions), `scroll-reveal-libraries` (AOS; a lighter tier than scroll-craft, not a replacement), `react-spring-physics` (gesture-driven spring motion in React), `animated-component-libraries` (Magic UI/React Bits, instead of hand-building a common pattern) | none | sde/ |
| 4 Build: 3D/scroll (Track B/D only) | SDE | `domain-aware-threejs`, `threejs-fundamentals`, `threejs-animation`, `threejs-interaction`, `threejs-loaders`, `threejs-postprocessing`, `threejs-shaders`, `shaders`, `scroll-craft`, `scroll-cinematic`, `scroll-film-studio`, `react-three-fiber` (only in a React app), `babylonjs-engine`/`playcanvas-engine` (only if the ADR picks one over Three.js), `aframe-webxr` (only for VR/AR), `pixijs-2d` (2D canvas/particle work, not 3D), `rive-interactive`/`spline-interactive` (designer-made interactive assets), `blender-web-pipeline`/`substance-3d-texturing` (asset export; use alongside domain-aware-threejs's live Blender MCP, not instead), `web3d-integration-patterns` (only when 2+ of the above are combined in one scene) | domain-aware-threejs | sde/ |
| 4 Build: add-on (opt-in) | SDE | `cutaway` | none | sde/ |
| 4 Build: content | SDE, PM | `never-write-like-this` (every word on the site), `slopmonster`, `ux-copy`, `prototype` (when the client must choose between 2–3 versions of a section), `copywriting`, `copy-editing`, `cro`, `offers`, `pricing`, `popups`, `signup`, `marketing-psychology`, `schema` (structured data), `programmatic-seo` (only if the client wants location/template pages at scale), `image` (marketing asset prep, alongside playbook §9) | none | sde/ |
| 4 Build: navigation | SDE | — | site-router agent (wires every new link, updates routes.md, in the same commit) | sde/, routes.md |
| 4 Build: data (only with a backend) | DBA, Security | `dba`, `security-engineer`, `security-review` | Neon | dba/, security/ |
| 5 Verify: design | QA | `design-loop`, `design-critique`, `review-animations`, `find-animation-opportunities`, `remove-animations`, `improve-animations`, `animation-performance`, `unslop` (fixes a site that already looks AI-generated — mainly for `/sitecraft in progress` jobs) | site-critic agent | reviews/ (critic rounds) |
| 5 Verify: function | QA, Security | `break-ui`, `browser-qa`, `verification-loop`, `frontend-a11y`, `accessibility-review`, `seo`, `security-review` | site-qa agent (tests, marks VERIFIED), site-bugfix agent (fixes), site-router agent (audits and fixes navigation bugs); built-in browser, chrome-devtools, Vercel | qa/, security/, reviews/, bug-log.md, routes.md |
| 5 Verify: SEO (opt-in) | QA | `openseo-seo-audit`, `seo-report` | openseo MCP (sign-in + credits) | qa/ |
| 6 Delivery | DevOps, SRE | `deploy`, `domains`, `env`, `documentation`, `analytics`, `conversion-tracking` | Vercel | devops/, sre/, client/handover.md |
| Close | all | `learn-taste` | none | DESIGN.md, lessons |

## Rules for using them

- **One direction.** The Phase 2 skills are inputs to one decision, not competing designs (playbook §4.4). Present one direction at G2.
- **All website text follows `never-write-like-this`.** Load it before writing or editing any text a visitor or the client reads: headings, body, buttons, form and error messages, meta descriptions, alt text, legal page drafts and the handover. Other copy skills may draft; this one has the last word. Run its check before G3 and G4. Text the client supplied stays as written unless they ask for edits.
- **Look at real work first.** Before Phase 2 picks a direction, review live references from [galleries.md](galleries.md) (Awwwards and others, plus hero, footer and CTA galleries).
- **Motion has to earn its place.** Run `animate`'s first question ("should this animate at all?") before adding any motion. Before G4, `site-critic` runs `review-animations`, and `remove-animations` cuts anything without a purpose.
- **Stack default.** Next.js on Vercel. ADR alternatives worth weighing:
  - Framer, if the client will edit layout often and there's no custom logic (needs the Framer MCP connected).
  - Astro, for a static content site.
  - Write the ADR even when the default wins.
- **CMS.** Add one only if the client asked to edit content themselves, and quote it at G1. Otherwise there's none, and later changes are a new job.
- **Palette.** Before inventing a color scheme, check `~/.claude/skills/design-loop/references/sanzo-wada-combinations.json` (348 tested combinations), then a UI-UX-Pro-Max-style palette dataset if installed, then generate new.
- **Cinematic prompt patterns (Track B/D).** `~/.claude/skills/domain-aware-threejs/prompts/` has 32 prompts from third-party packs, one file each. Study the closest one's structure, then write an original brief. Never paste one into client work, and never commit those files. They exist only on Nandan's machine.
- **`animate-expo` and `write-swift`** are native-app skills. They're not used here.
- **Navigation is `site-router`'s job alone.** No agent wires a link the map doesn't define, and no page ships that isn't in the map.
- **marketingskills is 19 of its 52 skills,** the ones that feed a one-time site build (copy, pricing, conversion, on-site SEO) rather than ongoing campaigns a care plan would cover (ads, cold-email, churn-prevention, social, and 29 others). The full pack is still in `~/dev/sitecraft/vendor/marketingskills/` if a job needs more.
- **open-seo's skills need the openseo MCP** (sign-in, and credits for crawl/SERP calls — same connection check as any other paid MCP, always ask first). Its own `seo-audit` is vendored as `openseo-seo-audit` so it doesn't collide with the installed `marketing:seo-audit` plugin skill. Only its 12 end-user skills are vendored; its repo's own dev-tooling skills (release notes, PR helpers) aren't.
- **`scrapling-official`** needs `python3` and `pip`/`uv` the first time. It's the fallback when firecrawl can't reach a competitor's page (anti-bot protection), not the default research path.
