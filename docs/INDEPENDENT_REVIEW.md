# Independent review: `{{branch}}`

> A template for an occasional deeper review, by a different person, agent or model from the one that built the work, such as before a release or after a large change. Copy it into the change's folder. The routine review is `review.md`.

Reviewed on {{date}}, comparing `{{base commit}}` with `{{head commit}}`. The emphasis is {{such as code quality, security or performance}}, using `AGENTS.md`, `docs/STANDARDS.md`, `docs/REVIEW.md`, the specs and the change's intent and plan.

**{{Number}} Important findings and {{number}} non-blocking nits.** {{The main concern in a sentence or two.}}

## Important

Each one reproduced against the current code.

### 1. {{Title that states the defect}}

**Location:** {{file and line}}

{{What happens and why.}}

**Reproduction:** {{steps or a test}}

**Suggested fix:** {{approach, and the test to add}}

## Nits: code quality and readability

### 1. {{Title}}

**Location:** {{file and line}}

{{The point and a suggestion.}}

## What is working well

{{Choices worth keeping.}}

## Validation and limits

- {{Commands run and their results}}
- {{What was not exercised}}
