# 3. Hunt

**When:** once per top invariant, highest rank first. **Budget:** 20 minutes in total, so 4 to 6 minutes each.

## By invariant

```text
Hunt for violations of invariant #[N]: "[paste the invariant]".

Method:
- List every code path that touches this asset: controller actions, API endpoints, background jobs, anything else. Not only the obvious one.
- For each path, trace four things: where the identifier or input comes from, where the record is loaded, where the access decision is made, and what is returned or changed.
- Include checks inherited from parent classes, mixins and middleware. Quote them.

Report each path as Safe (cite the check), Violation, or Unclear.
Output one table: path, file:line, verdict, the request that would show it described in words, confidence.
Do not fix anything.
```

## By bug class

Use these when the invariants are covered and time remains. Paste one line after this opener:

```text
Sweep the codebase for the bug class below. Same output table as before. Cite file:line. Do not fix anything.
```

- `Object-level access: any record loaded using an ID from the request without checking it belongs to the caller.`

- `Function-level access: privileged routes that an ordinary or anonymous user can reach.`

- `Login and recovery: password reset, emailed links and tokens (expiry, single use, bound to one user, compared safely), second-factor steps that can be skipped, session handling at login and logout.`

- `Mass assignment: request parameters that can set fields such as role, admin, owner or tenant.`

- `Injection: SQL built from strings, shell commands, dynamic method or class lookup from input, unsafe deserialization, template evaluation.`

- `Output and navigation: unescaped output, redirects built from request input.`

- `Files: upload type and size checks, storage path, download paths built from input.`

- `Secrets and crypto: hardcoded keys or passwords, weak or unsalted password hashing, home-made encryption.`

- `Data exposure: sensitive fields in API responses, logs, error pages or caches.`

- `Request forgery and cookies: state-changing routes without forgery protection, cookie flags.`

## If the app is Rails

Add this line to any hunt prompt:

```text
Rails specifics to check: find or where using params without scoping to the current user, skip_before_action, params.permit lists that include privileged fields, string interpolation inside where or order, html_safe and raw, redirect_to with params, send or constantize on input, send_file with a path from params, Marshal.load or YAML.load on input.
```

## Check before moving on

- Each Violation has a file and line you have looked at yourself.

- "Unclear" rows are not findings. Either resolve them or drop them.

- You did not let it hunt everything at once. One invariant at a time keeps the output checkable.
