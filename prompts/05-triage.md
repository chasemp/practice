# 5. Triage

**When:** after validation, before any fix. **Budget:** 5 minutes. Copy the result into `templates/findings.md`.

```text
Triage every Confirmed and Likely finding into one table:

ID, title, invariant broken, who can do it, what they gain, what they need first, severity (Critical, High, Medium, Low) with one line of reasoning, fix size (S, M, L).

Then group the findings by root cause, and say where one fix would close several.

I have [N] minutes left for fixes. Recommend an order. Say what you would leave unfixed and why.
```

Then make the call yourself:

```text
My order is [IDs]. I am fixing [ID] before [ID] because [reason]. I am leaving [ID] unfixed and will document it.
```

## Check before moving on

- Severity follows what the attacker gains and how little they need, not how interesting the bug is.

- You chose the order. Write one line in the session log on why it differs from the model's, if it does.

- Something is deliberately left unfixed. Saying what and why is part of the answer.
