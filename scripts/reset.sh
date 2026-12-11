#!/usr/bin/env bash
# Starts a new practice run: archives the current app/ and notes/, then builds a fresh vulnerable copy.
# Nothing is deleted. Old runs are kept under runs/.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"

export PGHOST="${PGHOST:-localhost}"
export PGPORT="${PGPORT:-5432}"
export PGUSER="${PGUSER:-postgres}"
export PGPASSWORD="${PGPASSWORD:-postgres}"

mkdir -p "$ROOT/runs"

if [ -d "$ROOT/app" ]; then
  mv "$ROOT/app" "$ROOT/runs/run-$STAMP"
  echo "Previous app saved to runs/run-$STAMP"
fi

if [ -d "$ROOT/notes" ]; then
  mv "$ROOT/notes" "$ROOT/runs/run-$STAMP-notes"
  echo "Previous notes saved to runs/run-$STAMP-notes"
fi

dropdb --if-exists railsgoat_development
dropdb --if-exists railsgoat_test

exec bash "$ROOT/scripts/setup.sh"
