# {{Project name}}

{{One or two sentences on what this solution is and who it's for.}}

If this file or `docs/` still holds `{{...}}` placeholders, the repo isn't set up yet. Say so, and follow "Set up this repo for your solution" in `README.md` with the person before building anything.

## Where to find things

Read `docs/spec.md` first. It summarizes the whole product as it stands today, holds the terms and quality rules every area shares, and indexes the area files in `docs/specs/`, which hold the detail. Then read only the area files the current change touches.

- `docs/STANDARDS.md`: how code is written in this repo. Follow it in every change
- `docs/TECH_STACK.md`: the stack
- `docs/BRANDING.md`: look and tone, for anything a user sees
- `docs/STATUS.md`: what's done so far
- `docs/REVIEW.md`: what every review checks
- `docs/IMPROVE.md`: how to improve this harness. Follow it at Deploy, after the review fixes and before the merge

Each change has a folder, `docs/changes/<branch name>/`. Read only the folder for the current branch and, when creating files, `docs/changes/template-change/`. The others are records of past changes.

## How a change works

Each stage ends with the person's approval. Don't start the next one without it.

1. **Plan:** help the person write `intent.md`. Ask questions until the problem, outcome, constraints and success criteria are clear. Put what you can't settle under Open questions.
2. **Design:** update `docs/spec.md` and `docs/specs/` to match the intent. Flag concerns about security, privacy, data, cost or scope.
3. **Build:** write `plan.md`, `review.md` and `ui-check.md` from the templates, all three tailored to this `intent.md`:
   - `plan.md`: the files that change, the order of work, the risks and the proof, detailed enough for someone who hasn't seen the conversation
   - `review.md`: a check for each success criterion, constraint and risk in this change, on top of `docs/REVIEW.md`
   - `ui-check.md`: the screens, states, sizes and interactions this change touches. If it touches no user interface, say so there with the reason

   After approval, implement the plan, writing tests before the code they test. If the build departs from the plan, update the plan and say so.
4. **Test:** run the checks and show their output.
5. **Deploy:** run `review.md` and `ui-check.md` and record the results in them. A reviewer reports and doesn't change code. If it says it left part of the change unread, run it again on that part before anyone acts on the review. Fix the findings, then follow `docs/IMPROVE.md`.
6. **Maintain:** a problem found in use becomes a new change with its own `intent.md`.

Update `docs/STATUS.md` when you finish a piece of work. If the work adds or changes behavior, a file or a test, update every spec file it affects in the same change, so the spec still describes the whole product. A new area gets its own file, copied from `docs/specs/template-spec.md`, and a line in the index. A note in STATUS.md doesn't count.

The project owner makes the commits. Don't commit unless asked, and don't put commits in a plan.

## Working on this computer

The working tree can hold uncommitted work, and local data such as {{path to local databases or files}} may not be in git. Leave both as you found them.

- To prove a test fails, break the code from your own copy of the file and put your copy back after. Don't undo the break through git, such as with `git checkout --` or `git restore`, which also throws away the uncommitted work in that file.
- Move, rename and delete files with `mv` and `rm`, not `git mv` or `git rm`, and leave git's index as you found it.
- Run the app on temporary data unless the person asks for their own: {{command}}.
- Stop every server and background command you start before you end your turn, and check its ports are free. Stop it by its own process ID, never by a name, which can stop other copies of the app too. If the person wants one left running, say so and how to stop it.
- {{Operating system and shell notes, or delete this line.}}

## Checks and tests

Run `{{check command}}` from the project root before calling any work finished, and fix failures until it passes. Fix the code, not the rules: don't add disable comments, ignores or exclusions, loosen a setting, or skip or delete a failing test. If a rule doesn't suit this project, ask first.

- It runs: {{formatting, lint, types, secrets scan, unit tests, end-to-end tests and coverage threshold}}
- Faster check while working: `{{quick check command}}`
- Hooks: {{what runs before a commit and when the agent finishes a turn}}
- CI: {{what runs on each push, and what it leaves out}}

A test that passes the second time still failed for a reason. Find the failed step before running it again.

## Things agents get wrong here

Add a line when the same mistake happens twice. `docs/IMPROVE.md` says how.
