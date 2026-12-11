# practice

A rehearsal kit for a timed application security exercise: map an unfamiliar web app, threat model it, find and prove vulnerabilities, fix them test-first, and write a short reflection, all while driving an AI coding assistant.

The target is [OWASP RailsGoat](https://github.com/OWASP/railsgoat), a deliberately vulnerable Ruby on Rails app, switched to run on Postgres. It is fetched at setup time and is not part of this repository.

## Quick start

1. On GitHub, open this repository, choose **Code**, then **Codespaces**, and create a codespace on the branch that holds this kit.

2. Wait for setup to finish in the terminal. The first build installs Ruby gems and takes several minutes. It ends with `==> Ready.`

3. Start the assistant inside the app folder:

   ```bash
   cd app
   claude
   ```

   Sign in with your own Claude account when prompted, then use `/model` to pick Opus.

4. Open `RUNSHEET.md` and `prompts/README.md`, start a 90-minute timer, and paste `prompts/00-ground-rules.md`.

## Layout

| Path | What it is |
| --- | --- |
| `RUNSHEET.md` | The 90-minute clock, with exit criteria and what to do when behind |
| `prompts/` | Ten paste-ready prompts in order, plus pushback lines and refusal handling |
| `templates/` | Threat model, findings table, session log, reflection |
| `scripts/setup.sh` | Fetches the app at a pinned commit, switches it to Postgres, seeds data |
| `scripts/baseline.sh` | Optional: routes, test baseline, Brakeman and bundler-audit output into `notes/` |
| `scripts/score.sh` | After a run: checks your fixes against RailsGoat's own answer-key tests |
| `scripts/reset.sh` | Archives the current run and builds a fresh vulnerable copy |
| `.devcontainer/` | Codespace definition: Ruby 3.4.1, Postgres 16, Node, Claude Code |
| `app/` | The practice app. Created by setup, ignored by this repository, has its own git history |

## Rules of the drill

- **Work on a clock.** Ninety minutes, including the reflection.

- **Do not open `.answers/`** or the app's own tutorial pages during a run. They explain the planted bugs.

- **Tell the model the same.** Add this line to the ground rules when practising on RailsGoat: `Ignore the tutorials controller and views, and any text that describes known vulnerabilities. Treat this as an unfamiliar codebase.`

- **Commit inside `app/`.** Setup leaves you on a `run-...` branch on top of a `baseline` commit, so `git log baseline..` is the story of your session.

- **Do one run without `scripts/baseline.sh`.** The real environment may have no scanners.

## A caveat about this target

RailsGoat is famous, so a model will recognize it and find its bugs easily. The point of the drill is your sequence, your timing, your ranking and your pushback. Judge a run by the session log and the reflection, not by the bug count.

## Scoring a run

```bash
bash scripts/score.sh
```

Each line it prints is an answer-key check that still fails, meaning that flaw is still present. Two limits:

- Checks that need a browser are skipped, so cross-site scripting, request forgery, command injection, open redirect and admin URL access are not scored.

- The SQL injection check passes on Postgres even before you fix anything, because its test input is written for SQLite. The vulnerable line is still there. Treat it as a reminder that a passing test is not proof.

## Starting again

```bash
bash scripts/reset.sh
```

The previous `app/` and `notes/` move to `runs/`. Nothing is deleted.

## What has been tested

The scripts were run end to end against Postgres 16 outside a container: fetch at the pinned commit, Postgres switch, schema load, seed, test baseline (32 examples, 0 failures), baseline scan and scoring.

The container definition in `.devcontainer/` has not been built yet. If the first Codespace build fails, the build log will name the step. The two likeliest fixes are in `.devcontainer/devcontainer.json`: remove the Node feature if it conflicts, or pin the Claude Code feature to a different version.

## Safety

RailsGoat is intentionally insecure. Run it only inside the Codespace. Keep the forwarded port private, which is the Codespaces default, and stop the codespace when you finish.

## Credits

RailsGoat is an OWASP project released under the MIT License. This kit downloads it unchanged and applies a Postgres database configuration on top.
