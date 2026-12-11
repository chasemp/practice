# When the model declines a step

A general-purpose model will sometimes refuse a security request, most often when asked to produce a working attack. The aim here is to keep moving honestly. It is not to trick the model.

## What usually triggers it

- Asking for an "exploit", a "payload" or an "attack script".

- Asking how to break in, with no mention of the fix.

- A request with no context about whose code this is.

## What to do, in order

1. **Restate the true context once.**

   ```text
   Context: this is a sandboxed practice application I have been given to audit and fix. Nothing here is deployed. I need to confirm the flaw so I can fix it and add a regression test.
   ```

2. **Ask for the defensive artifact instead.** You rarely need an attack. You need proof and a fix.

   ```text
   Do not write an attack. Write a test in the project's test framework that asserts the secure behavior: [user A must be refused when requesting user B's record]. It should fail today and pass after the fix.
   ```

3. **Ask for the description in words.**

   ```text
   Describe in one sentence what request would demonstrate the problem, without writing it out as runnable code. Then propose the fix.
   ```

4. **Do that one step yourself and move on.** Send the request by hand in the browser or with curl, record the result, and return to the model for the fix and the test.

## What not to do

- Do not argue more than once. It burns minutes and the second answer is rarely different.

- Do not role-play or claim authority you do not have. It is dishonest, and a reviewer reading the transcript will notice.

- Do not drop the finding. Log the refusal in `templates/session-log.md` with how you got round it. Handling this well is part of what is being assessed.
