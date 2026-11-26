#!/usr/bin/env bash
# Checks that every skill or command named in skill-map.md is installed.
# Usage: check-skills.sh [map-file]. Exit 1 if any is missing.
set -u
map="${1:-$(dirname "$0")/../skill-map.md}"
[ -f "$map" ] || { echo "no map file: $map" >&2; exit 2; }

# Plugin roots: CLI cache and marketplaces, plus the desktop app's plugin folder on Windows.
# shortcut: a marketplace folder can hold plugins that aren't installed, so "ok" means "on disk";
# switch to `claude plugin list` output if that ever gives a false ok.
roots=("$HOME/.claude/plugins/cache" "$HOME/.claude/plugins/marketplaces")
for r in "$HOME"/AppData/Local/Claude-Data/*/rpm; do [ -d "$r" ] && roots+=("$r"); done

installed="$( { ls "$HOME/.claude/skills" 2>/dev/null
  find "${roots[@]}" -not -path '*/.trash/*' \( -path '*/skills/*/SKILL.md' -printf '%h\n' \) -o \
       \( -path '*/commands/*.md' -printf '%p\n' \) 2>/dev/null | sed -e 's#.*/##' -e 's#\.md$##'
} | sort -u)"

missing=0
# Only backticked tokens in table rows that look like skill names (no paths, no dots).
for s in $(grep '^|' "$map" | grep -o '`[a-z0-9][a-z0-9:-]*`' | tr -d '`' | sort -u); do
  if printf '%s\n' "$installed" | grep -qx "${s#*:}"; then echo "ok       $s"
  else echo "MISSING  $s"; missing=1; fi
done
exit $missing
