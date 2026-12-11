# 90-minute run sheet

Start a visible timer. The times below are clock positions, not durations.

| Clock | Stage | Prompt | Exit when |
| --- | --- | --- | --- |
| 0:00 | Ground rules | `00` | Model says "ready" |
| 0:01 | Orient | `01` | You know the stack, the routes, where access is decided, and the test baseline |
| 0:10 | Threat model | `02` | Eight ranked invariants, with at least one change of your own |
| 0:22 | Hunt | `03` | Top three or four invariants traced |
| 0:42 | Validate | `04` | Each finding you will report has a failing test, or is withdrawn |
| 0:50 | Triage | `05` | You have chosen the fix order and what to leave |
| 0:55 | Remediate and fix | `06`, `07` | Top one to three fixed test-first, suite green, variants listed |
| 1:16 | Guardrail | `08` | One invariant check written or described |
| 1:20 | Reflect | `09` | Reflection done, work committed |
| 1:30 | Stop | | |

## If you fall behind

- **At 0:25 with no threat model:** stop mapping. Write five invariants yourself and hunt the top two.

- **At 0:50 with no validated finding:** pick the most likely one and validate only that.

- **At 1:00:** stop hunting, whatever you have.

- **At 1:20:** stop fixing, even mid-change. Revert anything half done. A clean partial result with a clear write-up beats a broken build.

## What a reviewer is likely to look for

- A ranking with reasons, made by you.

- Proof for each finding: a test that failed before and passes after.

- Small, readable commits.

- Evidence that you challenged the model: a withdrawn false positive, a narrowed fix, a re-ranked list.

- An honest list of what you did not get to.

## Before the real session

- GitHub account with two-factor sign-in working, and Chrome signed in to it.

- This repository's `prompts/` folder open in a second window, since the exercise environment will not contain it.

- A timer, and a blank copy of `templates/session-log.md` somewhere you can type.

- One question for the orientation: whether prepared prompts and notes are allowed, and what the reflection should look like.
