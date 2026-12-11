# 6. Remediate

**When:** once per finding you will fix, before any code changes. **Budget:** 5 minutes in total.

```text
Propose the fix for [ID] before writing it.

- Root cause in one sentence.
- Two options where they exist: the smallest local fix, and the structural fix that removes the class of bug (for example a scoped lookup helper, or a default-deny check in the base controller). One line of trade-offs each.
- What could break: callers, existing tests, behavior a user would notice.
- Tests: the failing test from validation, plus the legitimate-case test.

Wait for me to choose.
```

## Check before moving on

- You picked an option and can say why in one sentence. In a timed exercise the small fix now, with the structural fix written up, is usually the right call.

- You know which existing behavior the fix might change.
