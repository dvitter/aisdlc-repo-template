# Tech stack

## Stack

| Layer | Choice | Location |
| --- | --- | --- |
| Frontend | {{language, framework, or "none"}} | `src/{{...}}` |
| Backend | {{language, framework, or "none"}} | `src/{{...}}` |
| Data | {{database and migrations}} | |
| Sign-in | {{provider, or "none"}} | |
| Hosting | {{where it deploys and what triggers a deploy}} | |

## Ways to run it

{{How the local copy differs from the live one. The local copy and the tests should never touch live data.}}

## Settings and secrets

{{Each setting's name, what it's for and where it's set. Never put a secret value in the repo.}}

## Commands

| Command | What it does |
| --- | --- |
| {{dev}} | Starts the app locally |
| {{test}} | Runs all tests |
| {{check}} | Runs formatting, lint, types, secrets and all tests |
| {{quick check}} | The same, without the slow tests |
| {{format}} | Fixes formatting |

## Testing

{{Unit, integration and end-to-end tools, where the tests live, and the coverage threshold.}}
