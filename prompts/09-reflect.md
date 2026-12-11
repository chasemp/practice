# 9. Reflect

**When:** with at least 10 minutes left, whatever state the fixes are in. **Budget:** 8 minutes.

Write the section on where the model was wrong yourself, from `templates/session-log.md`. Use the prompt for the rest.

```text
Draft my reflection from this session. Under 400 words, plain language, first person.

Sections:
1. What I prioritized and why.
2. Findings table: ID, severity, status (fixed with test, confirmed not fixed, suspected).
3. What I chose not to do, and why.
4. What I would do with another day.
5. Guardrails I would add.

Use only facts from this session. Mark anything you are not sure happened with [check]. Leave a blank heading "Where the model was wrong and how I caught it". I will write that part.
```

## Check before handing in

- Every row in the findings table matches a commit or a test you can point to.

- No [check] marks remain.

- Your own section names at least two specific moments: a false positive withdrawn, a ranking you overruled, a fix you narrowed.

- The suite is green and the work is committed.
