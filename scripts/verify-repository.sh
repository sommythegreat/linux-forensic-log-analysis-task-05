#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for f in README.md .github/workflows/validate.yml scripts/create-mock-logs.sh scripts/capture-analysis.sh docs/step-by-step.md docs/explanations.md docs/commands_used.txt evidence/README.md screenshots/README.md reference/'Linux Task 03.pdf'; do
  [[ -f "$root/$f" ]] || { echo "Missing: $f" >&2; exit 1; }
done
bash -n "$root/scripts/create-mock-logs.sh" "$root/scripts/capture-analysis.sh"
echo 'Repository files and Bash syntax valid.'
