# Plan: {{change name}}

From [intent.md](intent.md). Status: draft.

> Written by the agent, approved by a person before any code. Detailed enough that someone who hasn't seen the conversation could build the change from it. The intent wins over the spec, and the spec wins over this plan. Update this file when the build departs from it.

## Summary

{{The approach in a few sentences, the requirement ids it covers and any new dependency, with the case for it.}}

## Files that change

| File | Change |
|---|---|
| `{{path}}` | {{what and why}} |

Include existing tests and docs that state something this change alters. Search for them.

## Order of work

Each phase ends with its tests passing.

1. {{phase: the tests written first, then the code}}
2. {{phase}}
3. Update docs/STATUS.md and the spec, and run the full checks.

## Risks

- **{{risk}}:** {{what could go wrong, and how the plan prevents or detects it}}

## Proof

| Success criterion or requirement | Test or check that proves it |
|---|---|
| {{id}} | {{test file and what it asserts}} |
