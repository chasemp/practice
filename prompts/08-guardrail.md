# 8. Guardrail

**When:** after the most important fix. **Budget:** 4 minutes. Skip the code if time is short, but keep the description for the write-up.

```text
For the root cause we just fixed, propose one guardrail that would stop it coming back. Options to consider:

- A test that enumerates every route or controller and fails if one lacks the required check.
- A default in the base class so new code is safe unless it opts out.
- A runtime check that raises when the invariant is violated.
- A lint rule.

If the smallest version fits in ten minutes, write it and run it. Otherwise describe it in three lines for my write-up, including what it would have caught today.
```

## Check before moving on

- The guardrail is stated as an invariant: something that must always or never be true.

- If you wrote it, it fails when you temporarily undo the fix. Try that once.
