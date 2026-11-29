#!/usr/bin/env bash
# Repo-specific checks for the local gate, called by scripts/gate.sh after its
# lints and before it builds, so they run in pre-push, in any sandbox that
# runs the gate, and by hand.
#
#   gate-checks.sh <merge-base>
#
# <merge-base> is where this branch left origin/main, or empty when there is
# no origin/main; in that case treat every tracked file as changed. Exit
# non-zero to fail the gate.
#
# scripts/gate.sh is Owned by the repo-ci-baseline Template and is overwritten
# on every Apply; this file is Seed, so it belongs to the repo. Put checks only
# this repo needs here, each guarded by the paths it covers, for example:
#
#   if git diff --quiet "$base" HEAD -- src/Tool; then :; else pnpm run check:tool; fi
set -euo pipefail

base="${1-}"

# Sandcastle's orchestration code (.sandcastle/): run its tests when this
# branch changes it, the root package files, or the branch-name and PR-title
# scripts its tests run its names through, or always without a base. CI's
# Build Solution job runs the same through .github/ci/prepare.sh.
# .sandcastle/sandbox-gate.sh runs them itself, every time, and sets SANDCASTLE_CHECK.
if [[ -n "${SANDCASTLE_CHECK:-}" ]]; then
  echo "Sandcastle tests: .sandcastle/sandbox-gate.sh runs them."
elif [[ -z "$base" ]] || ! git diff --quiet --no-renames "$base" HEAD -- .sandcastle package.json pnpm-lock.yaml pnpm-workspace.yaml scripts/check-branch-name.sh scripts/check-pr-title.sh; then
  echo "Sandcastle tests"
  pnpm install --frozen-lockfile
  pnpm run check:sandcastle
else
  echo "No Sandcastle or root package changes to test."
fi

# expose-dnx.sh, which prepare.sh runs in CI so the AppHost's build finds the
# Aspire CLI bundle: its tests and prepare.sh's, when any of them changed.
if [[ -z "$base" ]] || ! git diff --quiet --no-renames "$base" HEAD -- .github/ci/expose-dnx.sh .github/ci/prepare.sh .github/ci/tests/expose-dnx.test.sh .github/ci/tests/prepare.test.sh; then
  echo "expose-dnx.sh and prepare.sh tests"
  bash .github/ci/tests/expose-dnx.test.sh
  bash .github/ci/tests/prepare.test.sh
else
  echo "No expose-dnx.sh or prepare.sh changes to test."
fi
