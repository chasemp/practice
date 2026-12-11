#!/usr/bin/env bash
# Builds the practice target: OWASP RailsGoat at a pinned commit, running on Postgres.
# Runs automatically when the Codespace is created. Safe to run again.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP="$ROOT/app"
ANSWERS="$ROOT/.answers"
RAILSGOAT_REPO="https://github.com/OWASP/railsgoat.git"
RAILSGOAT_COMMIT="f5951f13089d85c979de09e7da3c8c0fb982f94a"

export PGHOST="${PGHOST:-localhost}"
export PGPORT="${PGPORT:-5432}"
export PGUSER="${PGUSER:-postgres}"
export PGPASSWORD="${PGPASSWORD:-postgres}"
export BUNDLE_WITHOUT="${BUNDLE_WITHOUT:-mysql}"

say() { printf '\n==> %s\n' "$*"; }
app_git() { git -C "$APP" -c user.name="practice" -c user.email="practice@example.invalid" "$@"; }

git config --global --add safe.directory "$ROOT" || true
git config --global --add safe.directory "$APP" || true

FRESH=0
if [ -d "$APP/.git" ]; then
  say "app/ already exists, leaving it alone. Run scripts/reset.sh for a fresh copy."
else
  FRESH=1
  say "Fetching RailsGoat at commit ${RAILSGOAT_COMMIT:0:12}"
  mkdir -p "$APP"
  git -C "$APP" init -q
  git -C "$APP" remote add origin "$RAILSGOAT_REPO"
  git -C "$APP" fetch -q --depth 1 origin "$RAILSGOAT_COMMIT"
  git -C "$APP" checkout -q -b baseline FETCH_HEAD

  say "Switching the app to Postgres"
  cp "$ROOT/overlay/config/database.yml" "$APP/config/database.yml"

  say "Setting the answer-key specs aside in .answers/"
  mkdir -p "$ANSWERS"
  rm -rf "$ANSWERS/vulnerabilities"
  mv "$APP/spec/vulnerabilities" "$ANSWERS/vulnerabilities"

  app_git add -A
  app_git commit -q -m "Practice baseline: Postgres config, answer-key specs set aside"
  app_git checkout -q -b "run-$(date +%Y%m%d-%H%M)"
fi

say "Installing gems (the first run takes several minutes)"
(cd "$APP" && bundle install --jobs 4)

say "Waiting for Postgres at $PGHOST:$PGPORT"
for _ in $(seq 1 60); do
  pg_isready -q -h "$PGHOST" -p "$PGPORT" && break
  sleep 1
done
pg_isready -h "$PGHOST" -p "$PGPORT"

db_exists() { psql -h "$PGHOST" -p "$PGPORT" -U "$PGUSER" -d postgres -Atc "select 1 from pg_database where datname='$1'" | grep -q 1; }

if db_exists railsgoat_development && [ "$FRESH" = "0" ]; then
  say "Databases already exist, leaving them alone"
else
  say "Creating and seeding the databases"
  (
    cd "$APP"
    bundle exec rails db:create db:schema:load db:seed
    RAILS_ENV=test bundle exec rails db:create db:schema:load
  )
fi

cat <<'EOF'

==> Ready.

  cd app
  bundle exec rspec --tag '~js'        # baseline tests, should be green
  bundle exec rails s -b 0.0.0.0       # app on port 3000
  claude                               # start Claude Code here, then /model to pick Opus

Open RUNSHEET.md and prompts/ in the editor before you start the clock.
EOF
