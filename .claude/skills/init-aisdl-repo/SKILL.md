---
name: init-aisdl-repo
description: Create a new AI-native SDLC project from this template, writing its folders and files, with their template content, into an empty repo.
argument-hint: <path to the empty repo>
disable-model-invocation: true
---

# Set up an empty repo from this template

Target: $ARGUMENTS

1. If no target is given above, ask for the path of the empty repo and stop until you have it.
2. Run the script from this skill's folder with the Bash tool, quoting both paths:

   ```sh
   bash "${CLAUDE_SKILL_DIR}/init.sh" "<target>"
   ```

   It creates the target if it doesn't exist and runs `git init` if it isn't a repo. It stops without writing anything if the target holds anything besides `.git` and this skill.
3. If it stops, show the person its message. Don't delete or move their files, and don't copy around the check.
4. Report what was created. Don't commit.
5. Tell the person to open the new repo in their coding agent and follow "Set up this repo for your solution" in its `README.md`.

## Changing the template

The skill carries its own copy of every file in `templates/`, so it works wherever the skill folder is. After changing a template file in the template repo, run `sync.sh` from the skill's folder to refresh that copy. When a file is added, renamed or removed, update the list in `sync.sh` and the layout in `README.md` first.
