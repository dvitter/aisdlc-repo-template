# Improve the harness

Run this at Deploy, after the review fixes and before the merge. It changes only the harness. If review findings are still open, or the review says it left part of the change unread, say so first and leave them to the review fixes.

1. Look at what went wrong on this change. Look in:
   - the report in the change's `review.md` and `ui-check.md`, including what they say they didn't check
   - the person's own messages in the coding agent's session logs, for anything they had to correct or say more than once. Claude Code keeps one `.jsonl` file per session in a folder under `~/.claude/projects/` named after the project's path
   - failed checks, hook results and failed tool calls in those logs, and anything the agent says it got wrong
   - the agents' shell commands, for what the person never saw, such as servers left running or anything run on local data
   - the reasons given for a failed test. A failure explained once and left is easy to miss when the cause comes back
   - harness changes on branches not merged yet, so this run doesn't make a fix another branch already has
2. For a mistake that has happened twice, in this change or across changes, add the correction to AGENTS.md or docs/REVIEW.md, or suggest a change to docs/STANDARDS.md for the person to make. If a tool can catch it, add it to the checks instead. Count two mistakes with the same cause as one seen twice. If the person keeps saying something AGENTS.md already says, check whether an agent broke the rule before adding anything. A mistake a hook already stops needs nothing more unless it did harm first.
3. Add each mistake that has happened only once to Seen once, with the change it came from and the fix you'd make if it comes back. Take out any that became a rule.
4. Remove anything out of date, in the harness docs and in docs/STATUS.md.
5. Say in docs/STATUS.md what this run changed.
6. Improve this file, so that the next round makes a better change. Keep this as the last step.

When you count a mistake in the logs, search the tool results and the person's messages, not whole entries, and leave out the session doing this run, which holds the words it's searching for.

## Seen once

- **{{change, short name}}:** {{what happened}}. Fix if it comes back: {{fix}}.
