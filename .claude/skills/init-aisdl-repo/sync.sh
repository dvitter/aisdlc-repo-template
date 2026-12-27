#!/usr/bin/env bash
# Refresh the skill's templates/ from this template repo's files.
set -euo pipefail

FILES=(
  .gitignore
  AGENTS.md
  README.md
  docs/BRANDING.md
  docs/IMPROVE.md
  docs/INDEPENDENT_REVIEW.md
  docs/REVIEW.md
  docs/STANDARDS.md
  docs/STATUS.md
  docs/TECH_STACK.md
  docs/spec.md
  docs/specs/template-spec.md
  docs/changes/template-change/intent.md
  docs/changes/template-change/plan.md
  docs/changes/template-change/review.md
  docs/changes/template-change/ui-check.md
  docs/mockups/README.md
  src/.gitkeep
)

skill=$(cd "$(dirname "$0")" && pwd)
repo=$(cd "$skill/../../.." && pwd)

# Check everything first, so a failure leaves templates/ as it was.
for file in "${FILES[@]}"; do
  [ -f "$repo/$file" ] || { echo "The repo is missing $file. Nothing was changed." >&2; exit 1; }
done

rm -rf "$skill/templates"
for file in "${FILES[@]}"; do
  mkdir -p "$skill/templates/$(dirname "$file")"
  cp "$repo/$file" "$skill/templates/$file"
done

echo "Copied ${#FILES[@]} files to $skill/templates"
