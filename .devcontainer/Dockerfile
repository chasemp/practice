# The practice app pins Ruby 3.4.1 in its Gemfile, so the image must match exactly.
FROM ruby:3.4.1

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      build-essential libpq-dev postgresql-client git curl \
 && rm -rf /var/lib/apt/lists/*

# Optional scanners used by scripts/baseline.sh.
# The real exercise may not have these, so the prompts do not depend on them.
RUN gem install brakeman bundler-audit --no-document
