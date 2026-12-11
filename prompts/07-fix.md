# 7. Fix

**When:** once per finding, after you chose the option. **Budget:** 18 minutes in total.

```text
Fix [ID] using option [A or B].

Rules:
- The failing test already exists. Make the smallest change that turns it green.
- Touch only what the fix needs.
- Run that test, then the whole suite. Show me the diff and the test output.
- If an unrelated test fails, stop and tell me. Do not edit a test to make it pass.

Then do variant analysis: search the codebase for the same pattern elsewhere and list every hit with a verdict. Do not fix variants until I say so.

Commit with a message of the form: "Fix <what> (<finding ID>): <why in one line>".
```

For variants worth fixing:

```text
Fix variants [list] the same way, one commit each, with a test each. Skip [list] and tell me in one line why each is safe or out of scope.
```

## Check before moving on

- You read the diff. It contains the fix and nothing else.

- The whole suite matches the baseline count plus your new tests.

- Variant analysis ran. One fixed controller with five identical unfixed ones is the classic incomplete answer.

- Each commit stands alone. A reviewer should be able to read the history as the story of the session.
