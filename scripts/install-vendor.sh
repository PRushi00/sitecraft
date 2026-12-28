#!/usr/bin/env bash
# Copies the vendored skill packs (Emil Kowalski's pack, cutaway, open-seo, Scrapling, the
# marketingskills subset) and the /sitecraft start command into ~/.claude/skills.
# Never overwrites: a skill that already exists is skipped, so local edits survive.
set -eu
root="$(cd "$(dirname "$0")/.." && pwd)"
dest="$HOME/.claude/skills"
mkdir -p "$dest"
for src in "$root"/vendor/emil-skills/*/ "$root/vendor/cutaway/" \
           "$root"/vendor/open-seo/*/ "$root"/vendor/scrapling/*/ "$root"/vendor/marketingskills/*/ \
           "$root"/vendor/claudedesignskills/*/ "$root"/vendor/ui-ux-pro-max/*/ "$root"/vendor/unslop/*/ \
           "$root"/vendor/never-write-like-this/*/; do
  name="$(basename "$src")"
  if [ -e "$dest/$name" ]; then echo "skip     $name (already installed)"
  else cp -r "$src" "$dest/$name"; echo "install  $name"; fi
done
# The /sitecraft start command (a user skill, like /hackathon) that loads the plugin's sitecraft:sitecraft.
if [ -e "$dest/sitecraft/SKILL.md" ]; then echo "skip     sitecraft (start command already installed)"
else mkdir -p "$dest/sitecraft"; cp "$root/starter/SKILL.md" "$dest/sitecraft/SKILL.md"; echo "install  sitecraft (start command)"; fi
# Emil's skills point at these shared notes; keep a copy beside his main skill.
for f in LICENSE ui-cheatsheet.md performance-cheatsheet.md; do
  [ -e "$dest/emil-design-eng/$f" ] || cp "$root/vendor/emil-skills/$f" "$dest/emil-design-eng/$f"
done
