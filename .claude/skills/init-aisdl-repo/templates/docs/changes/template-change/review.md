# Review: {{change name}}

> Write the checks with plan.md, tailored to [intent.md](intent.md), and have a person approve them before the build. Run them afterwards, in a session that didn't build the change. The reviewer follows [docs/REVIEW.md](../../REVIEW.md) as well, reports findings and doesn't change code.

## Checks for this change

One line for each success criterion, constraint, "Not in this change" item and risk.

| # | Check | From | Result |
|---|---|---|---|
| 1 | {{what must be true, and how to verify it}} | {{success criterion 1}} | {{pass, fail or not checked}} |
| 2 | {{what must not have changed or been added}} | {{constraint}} | |

**Look hardest at:** {{the parts of this change most likely to be wrong, such as money, permissions or data migration}}

## Report

Reviewed: {{what was compared with what, and the date}}

Not read: {{files or parts skipped, or "nothing"}}

Ran: {{commands run and their results, or why none}}

### Important

{{Findings with file and line, how to reproduce and the check or requirement broken, or "None".}}

### Nits

{{At most five, or "None".}}

## What was done about it

{{Each finding: fixed, or left and why.}}
