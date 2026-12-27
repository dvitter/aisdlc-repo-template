# Review policy

Every change is reviewed against this policy, and against its own `docs/changes/<branch name>/review.md`, before it merges. The reviewer reports its findings and doesn't change any code.

## Passes

Make a separate pass over every change for each of these:

- **Bugs:** the code does what it's meant to, including when something goes wrong. Before saying what the code does with an input, follow it from where it enters, and leave out a finding that nothing can reach.
- **Security:** no secrets or personal data are exposed, and nobody can do what they shouldn't. For every check on who sent a request or where it came from, ask whether the sender can set what it reads.
- **Matches the spec and plan:** the change does what `docs/spec.md`, the affected files in `docs/specs/` and the change's `plan.md` say, with nothing missing and nothing extra. For each thing the spec says can't happen, find the test that tries it the way it would really happen. Flag a claim that no test would catch being false.
- **Described by the spec:** flag code that no spec file describes, spec files the change affects but left out of date, and area files missing from the index.
- **Follows STANDARDS.md:** the change follows `docs/STANDARDS.md`.

{{Add passes your project needs, such as compliance, accessibility or cost.}}

## Important

An Important finding must be fixed before the change merges. A finding is Important if the change breaks behavior that should work, leaks data or breaks a rule in AGENTS.md.

## Nits

A nit is a small point, such as style or naming, that doesn't block the merge. Report at most five per review.

## Do not report

Anything the automated checks already enforce, and generated files {{paths}}.
