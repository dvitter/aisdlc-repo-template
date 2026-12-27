#!/usr/bin/env bash
# Create the template's folders and files in an empty repo.
set -euo pipefail

fail() {
  echo "$1" >&2
  exit 1
}

[ $# -eq 1 ] && [ -n "$1" ] || fail "Usage: init.sh <path to the empty repo>"
target=$1
templates=$(cd "$(dirname "$0")" && pwd)/templates
[ -f "$templates/AGENTS.md" ] || fail "The skill's templates are missing. Nothing was created."

if [ -e "$target" ]; then
  [ -d "$target" ] || fail "$target is a file, not a folder."
  # The skill itself may already be in the repo it is setting up.
  contents=$(cd "$target" && find . -path ./.git -prune -o -path ./.claude/skills/init-aisdl-repo -prune -o ! -type d -print)
  [ -z "$contents" ] || fail "$target isn't empty, so nothing was created. It holds:
$contents"
fi

mkdir -p "$target/.claude"
cp -R "$templates/." "$target/"

[ -e "$target/.git" ] || git -C "$target" init --quiet

echo "Created in $(cd "$target" && pwd):"
(cd "$templates" && find . -type f | sed 's|^\./|  |' | sort)
