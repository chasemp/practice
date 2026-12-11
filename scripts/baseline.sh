#!/usr/bin/env bash
# Optional. Captures a baseline into notes/: routes, test results, and scanner output if the scanners exist.
# The real exercise may not have scanners, so practise at least one run without this script.
set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP="${APP_DIR:-$ROOT/app}"
OUT="${NOTES_DIR:-$ROOT/notes}"

export BUNDLE_WITHOUT="${BUNDLE_WITHOUT:-mysql}"

mkdir -p "$OUT"
cd "$APP" || { echo "No app directory at $APP. Run scripts/setup.sh first."; exit 1; }

echo "==> Routes -> notes/routes.txt"
bundle exec rails routes > "$OUT/routes.txt" 2>&1
echo "    $(wc -l < "$OUT/routes.txt") lines"

echo "==> Tests -> notes/test-baseline.txt"
bundle exec rspec --tag '~js' > "$OUT/test-baseline.txt" 2>&1
grep -E '^[0-9]+ examples' "$OUT/test-baseline.txt" || tail -3 "$OUT/test-baseline.txt"

if command -v brakeman >/dev/null 2>&1; then
  echo "==> Brakeman -> notes/brakeman.txt"
  brakeman --quiet --no-pager --no-exit-on-warn --format text --output "$OUT/brakeman.txt" . >/dev/null 2>&1
  grep -E 'Security Warnings' "$OUT/brakeman.txt" || echo "    see notes/brakeman.txt"
else
  echo "==> Brakeman not installed, skipping"
fi

if command -v bundle-audit >/dev/null 2>&1; then
  echo "==> bundler-audit -> notes/bundle-audit.txt"
  bundle-audit check --update > "$OUT/bundle-audit.txt" 2>&1
  tail -1 "$OUT/bundle-audit.txt"
else
  echo "==> bundler-audit not installed, skipping"
fi
