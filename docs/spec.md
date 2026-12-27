# Spec: {{Project name}}

This file is the short version of the spec: the problem the product solves, what it is, the terms and quality rules every area shares, and an index of the [area files](#area-files) in `docs/specs/`, which hold the detail. Together they describe the product as it is today. A change edits the files it affects on its branch, so that once it's merged, the spec describes the product with that change in it. Each change's intent and plan are in `docs/changes/<branch name>/`.

The stack is in [TECH_STACK.md](TECH_STACK.md) and the look in [BRANDING.md](BRANDING.md).

## Problem

{{Who has what problem today, and what it costs them.}}

## What it is

{{What the product does about it, in a paragraph.}}

**Who uses it:** {{the users and how they use it}}

**How it runs:** {{where it runs, and how the local copy differs from the live one}}

**Main parts:**

| Part | What it's for |
|---|---|
| {{name}} | {{purpose}} |

**Not in the product yet:**

- {{something a reader might expect that's deliberately left out}}

## Terms

| Term | Meaning |
|---|---|
| {{term}} | {{one meaning, used the same way everywhere}} |

## Quality

Measurable rules that apply to every area.

- **Q1.** Performance: {{limits, and the data size they hold at}}
- **Q2.** Errors: {{such as no console errors or unhandled exceptions}}
- **Q3.** Accessibility: {{standard and level}}
- **Q4.** Supported platforms: {{browsers, devices or operating systems}}
- **Q5.** Security and privacy: {{what must never happen}}

## Area files

Each area of the product has a file in `docs/specs/` with its requirements. Requirement ids are unique across the files. A new requirement takes the next free id, and an id in use never changes.

| File | What it covers | Requirements |
|---|---|---|
| [{{area}}.md](specs/{{area}}.md) | {{summary}} | {{ids}} |
