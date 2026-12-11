# Prompt sequence

Paste these in order. Each file has one prompt in a code block, a time budget, and a short list of things to check before you move on.

| Step | File | Purpose | Minutes |
| --- | --- | --- | --- |
| 0 | `00-ground-rules.md` | Set the working agreement | 1 |
| 1 | `01-orient.md` | Map the app: stack, routes, data, identity, authorization | 9 |
| 2 | `02-threat-model.md` | Turn the map into ranked invariants | 12 |
| 3 | `03-hunt.md` | Look for violations, one invariant or bug class at a time | 20 |
| 4 | `04-validate.md` | Try to disprove each finding, then prove it with a failing test | 8 |
| 5 | `05-triage.md` | Rank, group by root cause, pick what to fix | 5 |
| 6 | `06-remediate.md` | Agree the fix before any code changes | 5 |
| 7 | `07-fix.md` | Fix test-first, run the suite, search for variants | 18 |
| 8 | `08-guardrail.md` | One check that stops the bug class returning | 4 |
| 9 | `09-reflect.md` | Draft the reflection from the session | 8 |

Two more files stay open in a side tab the whole time:

- `pushback.md`: lines for challenging the model. Use at least three per run.

- `when-claude-declines.md`: what to do when the model refuses a step.

## Rules for using them

- **Edit before you paste.** Fill in the bracketed parts. A prompt with your own ranking or suspicion in it produces better work than the stock text.

- **Read what comes back.** The exercise scores judgment. If you paste the next prompt without reading, you are scoring the model, not yourself.

- **Never skip step 4.** An unproven finding is the fastest way to hand in slop.

- **Steps 3, 4, 6 and 7 repeat.** Run them once per finding you choose to pursue.

- **Keep `templates/session-log.md` open** and jot one line each time you overrule the model. That log writes the best part of the reflection.
