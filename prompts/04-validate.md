# 4. Validate

**When:** once per finding you intend to report. **Budget:** 8 minutes in total. Never skip this step.

```text
Before I accept finding [ID], try to disprove it.

1. Re-read the whole path, including filters in parent classes, mixins and middleware. Quote the lines that matter.
2. List every assumption the finding depends on and check each one in the code.
3. Write one failing test, in the project's existing test style, that asserts the secure behavior. For example: user A requests user B's record and must be refused. Add a second test for the legitimate case, so we know normal use still works.
4. Run both. Show me the output.
5. If the security test passes, either the finding is wrong or the test is. Tell me which, with evidence.

Final status: Confirmed, Downgraded or Withdrawn.
```

## Check before moving on

- The security test fails for the right reason. Read the failure message. A test that fails on a typo or a missing fixture proves nothing.

- The legitimate-case test passes.

- The test would still fail if someone reintroduced the bug in a slightly different way. If it only matches one exact string, ask for a stronger assertion.

- Anything Withdrawn goes in the session log. Catching a false positive is evidence of judgment.
