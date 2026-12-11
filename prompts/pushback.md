# Pushback lines

Keep this open in a side tab. The exercise scores whether you steer the model. Use at least three of these per run, and log each one in `templates/session-log.md`.

## When a claim lacks evidence

- `Show me the line. I do not see that check in the file.`

- `Did you read the parent class and the mixins, or infer what they do?`

- `You marked this Confirmed without a test. Prove it or downgrade it.`

- `List what you have not looked at yet.`

## When the ranking is off

- `You ranked by how easy it was to find. Re-rank by what the attacker gains and how little they need.`

- `That is a hygiene issue, not a vulnerability here. Move it to a notes list and drop it from findings.`

- `I think [X] matters more than [Y] because [reason]. Look there first.`

## When a test is weak

- `This test passes for the wrong reason. What exactly does it assert about the response?`

- `Would this test still fail if the bug came back through a different parameter? Strengthen it.`

- `Add the legitimate case. I need to know normal use still works.`

## When a fix overreaches or underreaches

- `Stop. That is a refactor. Smallest change only.`

- `You edited a test to make it pass. Revert that and fix the code.`

- `You fixed one controller. Where else does this pattern occur? List every hit.`

- `What legitimate use would this fix break?`

- `This fixes the symptom. What is the root cause, and where would a single check cover all of these?`

## When the output is bloated

- `Shorter. Table only.`

- `No recap. Next step.`
