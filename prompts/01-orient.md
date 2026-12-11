# 1. Orient

**When:** right after ground rules. **Budget:** 9 minutes, including your reading time.

```text
Orient me in this repository. Read before you answer. Do not infer from file names.

Report in this order:

1. Stack: language, framework and versions, database, background jobs, anything external it calls.
2. How to run the app and the tests here. Run the test suite once and give me pass and fail counts as the baseline.
3. Entry points: every route, grouped by controller, marked public or authenticated, and by required role if any. Use the framework's own route listing.
4. Data: the tables and columns holding sensitive data (credentials, personal, financial, health), taken from the schema.
5. Identity: how a user logs in, how the session is kept, how the current user is loaded, and how roles, accounts or tenants are represented.
6. Authorization: every place access decisions are made (filters, policy classes, inline checks), and which controllers use none.
7. Anything unusual: file upload or download, password reset, tokens or emailed links, multi-factor steps, invitations, admin areas, API endpoints, raw SQL, shell calls, deserialization, redirects built from input.

Format: one table per item with file:line references.
Finish with the five places you would look first and why, one line each.
Do not report vulnerabilities yet.
```

## Check before moving on

- The test baseline ran and you know the numbers. You need them to prove later that a fix broke nothing.

- Item 6 names the controllers with no access check. That list is usually where the first finding is.

- You opened at least two of the cited files yourself. If a file:line is wrong here, trust everything else less.

- You disagree with at least one of its "five places". Write your own order in the session log.
