#!/usr/bin/env bash
# Rough score for a finished run. Use it only after the clock stops.
#
# It runs RailsGoat's own answer-key specs, which setup.sh set aside in .answers/.
# In those specs a FAILURE means that vulnerability is still present.
#
# Limits:
# - Browser-driven specs are skipped (no Chrome here), so XSS, CSRF, command injection,
#   open redirect and admin URL access are not scored.
# - The SQL injection spec passes on Postgres even when unfixed, because its payload is
#   written for SQLite. A passing test is not proof. Check the code.
set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP="${APP_DIR:-$ROOT/app}"
ANSWERS="${ANSWERS_DIR:-$ROOT/.answers}"
OUT="${NOTES_DIR:-$ROOT/notes}"

export BUNDLE_WITHOUT="${BUNDLE_WITHOUT:-mysql}"

if [ ! -d "$ANSWERS/vulnerabilities" ]; then
  echo "No answer-key specs found in $ANSWERS."
  exit 1
fi
if [ -e "$APP/spec/vulnerabilities" ]; then
  echo "$APP/spec/vulnerabilities already exists. Move it away first."
  exit 1
fi

mkdir -p "$OUT"
cp -r "$ANSWERS/vulnerabilities" "$APP/spec/vulnerabilities"
trap 'rm -rf "$APP/spec/vulnerabilities"' EXIT

cd "$APP" || exit 1
bundle exec rspec spec/vulnerabilities --tag '~js' > "$OUT/score.txt" 2>&1

echo "Still vulnerable (each line is one failing answer-key check):"
grep -E '^rspec ' "$OUT/score.txt" | sed 's/^rspec /  /' || true
echo
grep -E '^[0-9]+ examples' "$OUT/score.txt" || tail -5 "$OUT/score.txt"
echo "Full output: notes/score.txt"
