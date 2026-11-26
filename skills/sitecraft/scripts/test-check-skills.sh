#!/usr/bin/env bash
# Self-check for check-skills.sh: a known skill passes, a fake one is reported and fails the run.
set -u
dir="$(cd "$(dirname "$0")" && pwd)"
tmp="$(mktemp)"; trap 'rm -f "$tmp"' EXIT
printf '| x | `be-ambitious`, `no-such-skill-zz` | .10x/specs/ |\n' > "$tmp"
out="$(bash "$dir/check-skills.sh" "$tmp")"; code=$?
[ $code -eq 1 ] || { echo "FAIL: expected exit 1, got $code"; exit 1; }
grep -q 'ok       be-ambitious' <<<"$out" || { echo "FAIL: be-ambitious not found"; exit 1; }
grep -q 'MISSING  no-such-skill-zz' <<<"$out" || { echo "FAIL: fake skill not flagged"; exit 1; }
echo "PASS"
