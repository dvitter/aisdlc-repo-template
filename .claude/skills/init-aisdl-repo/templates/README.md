# {{Project name}}

This repository is a template for building any solution with an AI-native software development lifecycle, following the stages in Anthropic's [AI-native SDLC playbook](https://claude.com/resources/articles/the-ai-native-sdlc-playbook). People decide what to build and approve each step. A coding agent, such as Claude Code, does the drafting and building.

> Once the repo is set up, replace this introduction with a description of your solution, and keep the sections on making changes.

## The lifecycle

| Stage | What happens | Artifact | A person approves |
| --- | --- | --- | --- |
| 1. Plan | Describe the problem and the outcome, with the agent asking questions | `docs/changes/<branch>/intent.md` | The intent |
| 2. Design | Turn the intent into requirements and design | `docs/spec.md` and `docs/specs/` | The spec changes and any flagged concerns |
| 3. Build | Plan the work, say how it will be checked, then build it | `plan.md`, `review.md`, `ui-check.md` | The plan and both checklists, before any code |
| 4. Test | Prove the change does what the plan says | Tests and check output | The results |
| 5. Deploy | Review, fix, improve the harness, merge | `review.md` and `ui-check.md` results | The merge |
| 6. Maintain | Watch the running solution; a problem starts a new change | A new `intent.md` | Fix now, schedule or dismiss |

The *harness* is everything that guides the agent: [AGENTS.md](AGENTS.md), the docs, the checks and the hooks.

## Set up this repo for your solution

### 1. Create your repo

In Claude Code, open the template repository and run `/init-aisdl-repo <path to your empty repo>`. Or copy the template's files into a new folder yourself and run `git init` there.

Install your coding agent. It takes its instructions from [AGENTS.md](AGENTS.md).

### 2. Fill in the placeholders

Every `{{...}}` marks something to fill in or delete. You can ask your agent to do it with you:

> Set up this repo for my solution. Interview me about what I'm building, then fill in every `{{...}}` placeholder. Don't write application code yet.

Work in this order, since each file builds on the ones before:

| File | What to decide |
| --- | --- |
| [docs/spec.md](docs/spec.md) | The problem, the users, the scope, terms and quality rules |
| [docs/TECH_STACK.md](docs/TECH_STACK.md) | Languages, frameworks, data, hosting, commands and tests |
| [docs/STANDARDS.md](docs/STANDARDS.md) | Coding rules |
| [docs/BRANDING.md](docs/BRANDING.md) | Look and tone. Delete it if there's no user interface. |
| [AGENTS.md](AGENTS.md) | Commands, safety rules and hooks |
| [docs/REVIEW.md](docs/REVIEW.md) | What every review checks |
| [README.md](README.md) | What your solution is and how to run it |

To find what's left, search for `{{`. Placeholders in `docs/changes/template-change/` and `docs/specs/template-spec.md` stay, because those files are copied for each new change or area.

### 3. Build the harness

Make your first change the project's skeleton, using the steps below. Its intent should cover:

- One command that runs the formatting, lint, type, secrets and test checks
- A secrets scan, with `.env` and other secret files ignored by git
- A pre-commit hook for the fast checks, and CI that runs them on every push
- Agent hooks in `.claude/settings.json`, such as one that blocks edits to secret files and one that runs the fast checks when the agent finishes a turn

Then record the real commands and hooks in [AGENTS.md](AGENTS.md).

## Make a change

Use one branch and one folder for each change. Name the folder after the branch, without slashes.

1. **Plan.** Create the branch and its folder, and copy the intent template:

   ```sh
   git switch -c my-change
   mkdir docs/changes/my-change
   cp docs/changes/template-change/intent.md docs/changes/my-change/
   ```

   Write your intent, or ask the agent: "Interview me and write intent.md for this change." Answer its open questions and accept the file.

2. **Design.** "Read this change's intent.md and update the spec. Flag any concerns." Review the changes to `docs/spec.md` and `docs/specs/`.

3. **Plan the build.** "Write plan.md, review.md and ui-check.md for this change, tailored to its intent.md, from the templates in docs/changes/template-change/." Correct them until you accept them. No code is written before this.

4. **Build and test.** "Implement plan.md." The agent writes tests first, keeps the plan and spec true, and runs the checks.

5. **Check.** In a new session, so the reviewer hasn't seen the build: "Run this change's review.md", then "Run this change's ui-check.md". Each records its findings in the same file.

6. **Deploy.** Have the agent fix the findings, then follow [docs/IMPROVE.md](docs/IMPROVE.md). Commit and merge.

7. **Maintain.** When something goes wrong in use, start a new change at step 1.

## Layout

```
AGENTS.md              Instructions for coding agents
docs/
  spec.md              The whole product today, in short
  specs/               One file for each area of the product
  changes/<branch>/    intent.md, plan.md, review.md, ui-check.md
  STATUS.md            What's done and what's open
  TECH_STACK.md        The stack
  STANDARDS.md         How code is written
  BRANDING.md          Look and tone
  REVIEW.md            What every review checks
  INDEPENDENT_REVIEW.md  Template for an occasional deeper review
  IMPROVE.md           How to improve the harness after each change
  mockups/             Screen designs
src/                   Application code
```

## Run it locally

{{Prerequisites, install steps, settings in `.env` and the command that starts the app.}}
