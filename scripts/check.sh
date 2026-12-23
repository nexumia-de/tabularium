#!/usr/bin/env bash
# What this repository's CI checks, in one command: run it before every
# push. The job check of .github/workflows/ci.yml calls it, so both run
# the same.
#
# Usage: check.sh [TEST-ARGUMENT...]
#
#   (none)   npm run check: syntax, all tests, build
#
# Arguments go to Node's test runner and only those tests run, e.g.
#   scripts/check.sh test/cycle.test.mjs
#
# Nothing to install: there are no npm packages.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

# CI runs the version in .nvmrc. The same major is enough: the cloud hosts
# bring their own minor.
wanted=$(<.nvmrc)
found=$(node --version) || {
  echo "check: Node ${wanted%%.*} is needed (.nvmrc), no node found." >&2
  exit 1
}
found=${found#v}
if [[ ${found%%.*} != "${wanted%%.*}" ]]; then
  echo "check: Node ${wanted%%.*} is needed (.nvmrc), found $found." >&2
  exit 1
fi

# Git sets GIT_DIR for hooks in a linked worktree; the tests' git commands
# would then work on this repository instead of their own.
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE

if (($#)); then
  node --test "$@"
  echo "check: the chosen tests passed; without arguments everything runs."
else
  npm run check
  echo "check: passed."
fi
