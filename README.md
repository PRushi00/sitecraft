# sitecraft

A Claude Code team that builds websites for paying clients, from the client's brief and the quote to a launched site the client owns, with a handover.

- **Backbone:** [10x-Team](https://github.com/Jaan-Mustafa/10x-Team)'s 12-role process: phases 0–6, `.10x/` state, ADRs, hard gates.
- **Craft:** `claude-build-playbook` for every design and build decision.
- **Taste:** design, motion and 3D skills loaded per phase ([skill-map](skills/sitecraft/skill-map.md)), including Emil Kowalski's animation pack.
- **Client layer:** five gates (scope & quote, direction, slice, preview, launch), change requests, a launch checklist and a client handover.
- **Independent critic:** `site-critic` reviews every round in a fresh context, because 10x's role switching would otherwise mean the builder grades its own work.

## Start it

In the Claude desktop app (the critic and QA need its built-in browser), open a session and type:

> /sitecraft

Add the brief or a client folder after the command if you have one, e.g. `/sitecraft ~/dev/clients/bakery`. Each client gets its own folder and private repo (`~/dev/clients/<slug>`, `client-<slug>`).

## Install

```bash
claude plugin marketplace add ~/dev/sitecraft     # or: claude plugin marketplace add PRushi00/sitecraft
claude plugin install sitecraft@sitecraft
```

Requires:

- the **10x-Team** plugin
- the user skills listed in the skill map: run `bash skills/sitecraft/scripts/check-skills.sh` and every line should say `ok`
- the Vercel MCP, the built-in browser, and the chrome-devtools MCP

Figma, motionsites, domain-aware-threejs, Neon, and Framer or Floot are used when the project needs them.

## Layout

```
.claude-plugin/          plugin.json, marketplace.json
skills/sitecraft/
  SKILL.md               the lead: precedence, 10x overrides, client gates, done-definition, cutaway rule
  skill-map.md           10x phase → roles → skills → MCPs → state files
  templates/             client-brief (questionnaire), launch-checklist, handover (client-facing)
  scripts/               check-skills.sh (connection check), test-check-skills.sh
agents/site-critic.md    fresh-context design critic; never edits code
lessons.md               seed for ~/.claude/sitecraft/lessons.md (permanent, across clients)
```

Per-machine files, not in this repo: `~/.claude/sitecraft/lessons.md` and `~/.claude/sitecraft/rate-card.md`. The rate card is your prices; the lead asks for it on the first quote.

## Precedence

1. Your chat message.
2. Safety and the always-gated stops.
3. 10x-Team.
4. claude-build-playbook.
5. sitecraft's overrides, which settle the known conflicts between the two. For example: `.10x/` is the only state, and grouped questions are used once a brief exists.

## cutaway

`cutaway` is an opt-in add-on. The lead offers it only when a brief has a product image and asks for a 3D showcase or exploded view. Its first run needs `npm install`, Playwright Chromium, ffmpeg and Python.
