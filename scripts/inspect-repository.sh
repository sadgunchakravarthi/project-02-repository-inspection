#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT=$(git rev-parse --show-toplevel)
cd "$REPO_ROOT"

printf '===== REPOSITORY INSPECTION =====\n'
printf 'Repository: %s\n' "${GITHUB_REPOSITORY:-local}"
printf 'Root: %s\n' "$REPO_ROOT"
printf 'Commit: %s\n' "$(git rev-parse HEAD)"
printf 'Event: %s\n' "${GITHUB_EVENT_NAME:-local}"
printf 'Runner: %s / %s\n' "${RUNNER_OS:-local}" "${RUNNER_ARCH:-unknown}"

printf '\n===== GIT HISTORY =====\n'
git log -1 --oneline
printf 'Shallow repository: %s\n' "$(git rev-parse --is-shallow-repository)"

printf '\n===== TRACKED FILES =====\n'
git ls-files
printf '\n===== REQUIRED SOURCE FILE =====\n'
test -f src/app.py
ls -l src/app.py

printf '\n===== WORKING TREE STATUS =====\n'
git status --short
printf '\nInspection complete\n'
