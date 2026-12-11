# 2. Threat model

**When:** after the map. **Budget:** 12 minutes. Fill `templates/threat-model.md` as you go.

```text
Build a threat model from what you mapped. One page.

1. Assets: what an attacker wants here, ranked.
2. Actors: anonymous visitor, ordinary user, a user of another account or tenant, privileged user, and anyone who supplies content the app later processes.
3. Trust boundaries: each place data moves from less trusted to more trusted.
4. Abuse cases, written as invariants in the form "A <actor> must never be able to <action>". Cover at least: reading another user's or tenant's records, changing them, gaining a role, bypassing a login or second factor, reusing or guessing a token or emailed link, reaching admin functions, and making the server run or fetch something.
5. Rank the invariants by impact times how reachable the code path is. One line of reasoning each.
6. For the top eight, name the exact code locations to inspect.

Do not look for bugs yet.
Output: one table with rank, invariant, actor, asset, code locations.
```

Then add your own judgment before hunting:

```text
Changes to your ranking:
- Move [invariant] to the top because [reason from the domain or the data].
- Add this invariant you missed: "[actor] must never be able to [action]".
- Drop [invariant]. It does not matter here because [reason].
Give me the revised table only.
```

## Check before moving on

- Every invariant is testable. "The app should be secure" is not one.

- The ranking reflects what the data is worth, not what is easiest to find.

- You made at least one change of your own. Note it in the session log.
