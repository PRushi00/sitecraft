#!/usr/bin/env bash
# Copies the vendored skill packs (Emil Kowalski's pack, cutaway) into ~/.claude/skills.
# Never overwrites: a skill that already exists is skipped, so local edits survive.
set -eu
root="$(cd "$(dirname "$0")/.." && pwd)"
dest="$HOME/.claude/skills"
mkdir -p "$dest"
for src in "$root"/vendor/emil-skills/*/ "$root/vendor/cutaway/"; do
  name="$(basename "$src")"
  if [ -e "$dest/$name" ]; then echo "skip     $name (already installed)"
  else cp -r "$src" "$dest/$name"; echo "install  $name"; fi
done
# Emil's skills point at these shared notes; keep a copy beside his main skill.
for f in LICENSE ui-cheatsheet.md performance-cheatsheet.md; do
  [ -e "$dest/emil-design-eng/$f" ] || cp "$root/vendor/emil-skills/$f" "$dest/emil-design-eng/$f"
done
