#!/usr/bin/env bash
# Repo-specific CI setup, called by ci.yml after it restores and before it builds.
#
#   prepare.sh build              in the "Build Solution" job
#   prepare.sh test <test-name>   in each "Tests: <test-name>" matrix job
#
# ci.yml is Owned by the repo-ci-baseline Template and is overwritten on every
# Apply; this file is Seed, so it belongs to the repo. Put what only this repo
# needs here: tools the build runs (for example `corepack enable` for pnpm),
# images to pull or projects to publish before a test project runs. To pass
# environment variables to the later steps, append NAME=value lines to
# "$GITHUB_ENV".
#
# The test name comes from a file name in the PR, so treat it as data: quote
# it and never eval it.
set -euo pipefail

job="${1:?usage: prepare.sh build|test [test-name]}"
test_name="${2:-}"

# Building src/Web runs the Tailwind CSS build through pnpm (its csproj runs
# `pnpm install --frozen-lockfile` itself when node_modules is missing), and
# the Bunit and E2E test projects build it too. Corepack provides the pnpm
# version pinned by "packageManager" in src/Web/package.json; the build step
# that first runs pnpm comes later, so it gets the no-prompt setting too.
enable_pnpm() {
  export COREPACK_ENABLE_DOWNLOAD_PROMPT=0
  echo "COREPACK_ENABLE_DOWNLOAD_PROMPT=0" >> "${GITHUB_ENV:-/dev/null}"
  corepack enable
}

# The E2E host serves the web app over HTTPS with the ASP.NET Core dev
# certificate, and the AppHost's health check (and the web app's calls to the
# API) reject it unless it's trusted. On Linux, --trust exports it to
# ~/.aspnet/dev-certs/trust, which OpenSSL reads only through SSL_CERT_DIR.
trust_dev_cert() {
  # Exit code 4 is partial trust: OpenSSL (what .NET reads) trusts the
  # certificate, but the runner has no browser store to add it to. Playwright
  # ignores HTTPS errors, so that's enough.
  local status=0
  dotnet dev-certs https --trust || status=$?
  if (( status != 0 && status != 4 )); then
    return "$status"
  fi
  local trust_dir="$HOME/.aspnet/dev-certs/trust"
  local system_dir
  system_dir="$(openssl version -d | sed -E 's/^OPENSSLDIR: "(.*)"$/\1/')/certs"
  echo "SSL_CERT_DIR=${trust_dir}:${system_dir}" >> "${GITHUB_ENV:-/dev/null}"
}

# Sandcastle's orchestration code (.sandcastle/): run its tests when the PR
# changes it, the root package files, or the branch-name and PR-title scripts,
# as the local gate's
# .github/ci/gate-checks.sh does. Without an origin/main to compare with, run them.
sandcastle_tests() {
  local base
  if base="$(git merge-base HEAD origin/main 2>/dev/null)" \
    && git diff --quiet --no-renames "$base" HEAD -- .sandcastle package.json pnpm-lock.yaml pnpm-workspace.yaml scripts/check-branch-name.sh scripts/check-pr-title.sh; then
    echo "No Sandcastle or root package changes to test."
    return
  fi
  # The tests are TypeScript run by node --test with a glob: they need a Node
  # that strips types unflagged (22.18+). The job has no setup-node, so say
  # so plainly if the runner's default Node is too old.
  if ! node -e 'process.exit(process.features.typescript ? 0 : 1)' 2>/dev/null; then
    echo "::error::The Sandcastle tests need Node 22.18 or later; the runner has $(node --version)."
    exit 1
  fi
  pnpm install --frozen-lockfile
  pnpm run check:sandcastle
}

# The build job and the test jobs whose project references the AppHost build
# it, and its build sets up the Aspire CLI bundle with dnx (see expose-dnx.sh).
# Every job runs this, which changes nothing where dnx is already on PATH, so
# a new test project that starts the AppHost needs no change here.
expose_dnx() {
  bash "$(dirname "${BASH_SOURCE[0]}")/expose-dnx.sh"
}

case "$job" in
  build) enable_pnpm; expose_dnx; sandcastle_tests ;;
  test)
    enable_pnpm
    expose_dnx
    if [[ "$test_name" == "AppHost.Tests.E2E" ]]; then
      trust_dev_cert
    fi
    ;;
  *) echo "prepare.sh: unknown job '$job'" >&2; exit 2 ;;
esac
