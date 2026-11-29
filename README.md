# IssueManager

[![.NET 10](https://img.shields.io/badge/.NET-10-512BD4?logo=dotnet)](https://dotnet.microsoft.com/)
[![MIT License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![xUnit Tests](https://img.shields.io/badge/Tests-xUnit-blueviolet?logo=github)](https://github.com/mpaulosky/IssueManager/actions/workflows/ci.yml)
[![Latest Release](https://img.shields.io/github/v/release/mpaulosky/IssueManager?logo=github&color=blue&label=Release)](https://github.com/mpaulosky/IssueManager/releases/latest)

[![CI/CD](https://github.com/mpaulosky/IssueManager/actions/workflows/ci.yml/badge.svg)](https://github.com/mpaulosky/IssueManager/actions/workflows/ci.yml)

[![CodeCov Coverage](https://codecov.io/gh/mpaulosky/IssueManager/branch/main/graph/badge.svg)](https://codecov.io/gh/mpaulosky/IssueManager)
[![Coverage Trend](https://img.shields.io/badge/Coverage-Trend-blue?logo=codecov)](https://codecov.io/gh/mpaulosky/IssueManager/commits/main)
[![Coverage Gate](https://img.shields.io/badge/Coverage%20Gate->80%25-brightgreen?logo=codecov)](https://github.com/mpaulosky/IssueManager/actions/workflows/ci.yml)

[![Open Issues](https://img.shields.io/github/issues/mpaulosky/IssueManager?color=0366d6)](https://github.com/mpaulosky/IssueManager/issues?q=is%3Aopen+is%3Aissue)
[![Closed Issues](https://img.shields.io/github/issues-closed/mpaulosky/IssueManager?color=6f42c1)](https://github.com/mpaulosky/IssueManager/issues?q=is%3Aclosed+is%3Aissue)
[![Open PRs](https://img.shields.io/github/issues-pr/mpaulosky/IssueManager?color=28a745)](https://github.com/mpaulosky/IssueManager/pulls?q=is%3Aopen+is%3Apr)
[![Closed PRs](https://img.shields.io/github/issues-pr-closed/mpaulosky/IssueManager?color=6f42c1)](https://github.com/mpaulosky/IssueManager/pulls?q=is%3Aclosed+is%3Apr)

An issue management application built with modern architecture patterns and async/reactive workflows.
IssueManager demonstrates vertical slice architecture, CQRS, and MongoDB integration in a production-ready .NET application.

## Quick Start

1. **Prerequisites:** .NET 10 SDK, Docker (for MongoDB), and the [Aspire CLI](https://aspire.dev/get-started/install-cli/)
   or the .NET SDK's folder (which holds `dnx`) on `PATH`: building the AppHost needs the CLI's bundle, sets it up with
   `dnx aspire.cli` when there's no `aspire`, and fails with ASPIRE009 without either.
2. **Clone & Restore:**

   ```bash
   git clone https://github.com/mpaulosky/IssueManager.git
   cd IssueManager
   dotnet restore
   ```

3. **Run:** `dotnet run --project AppHost` (Aspire orchestration)
4. **Open:** `https://localhost:5001` (Blazor UI)

## Tech Stack

- **.NET 10** — Latest stable framework
- **Aspire** — Service orchestration & local dev
- **Blazor** — Interactive web UI (server-side rendering)
- **MongoDB.EntityFramework** — Data access
- **CQRS** — Command/query separation
- **Vertical Slice Architecture** — Feature-based organization

## Architecture

Features are organized as vertical slices—each slice owns its complete stack from API to UI. Commands handle writes, queries handle reads. MongoDB is our primary data store.
Aspire manages service topology and local development.

## Contributing

See [CONTRIBUTING.md](docs/CONTRIBUTING.md) and the [Code of Conduct](docs/CODE_OF_CONDUCT.md).
Branches, worktrees, commits, PRs, merging and releases follow [PROCESS.md](docs/PROCESS.md).

## License

See [LICENSE](LICENSE) for details.

## Releases

<!-- RELEASES_START -->

| Version | Date | Title | Blog post |
| ------- | ---- | ----- | --------- |
| [v0.0.90](https://github.com/mpaulosky/IssueManager/releases/tag/v0.0.90) | 2026-11-23 | chore(deps): Remove the central package pins no project references | [Post](https://github.com/mpaulosky/IssueManager/blob/main/docs/blogs/2026-11-23-pr-352-chore-deps-remove-the-central-package-pins-no-project-references.md) |
| [v0.0.89](https://github.com/mpaulosky/IssueManager/releases/tag/v0.0.89) | 2026-11-18 | chore(sandcastle): Rename the sandbox gate to sandbox-gate.sh | [Post](https://github.com/mpaulosky/IssueManager/blob/main/docs/blogs/2026-11-18-pr-347-chore-sandcastle-rename-the-sandbox-gate-to-sandbox-gate-sh.md) |
| [v0.0.88](https://github.com/mpaulosky/IssueManager/releases/tag/v0.0.88) | 2026-11-18 | chore(deps): Bump Aspire to 13.6.5 for security advisories | [Post](https://github.com/mpaulosky/IssueManager/blob/main/docs/blogs/2026-11-18-pr-345-chore-deps-bump-aspire-to-13-6-5-for-security-advisories.md) |
| [v0.0.87](https://github.com/mpaulosky/IssueManager/releases/tag/v0.0.87) | 2026-11-01 | chore: Update favicon to the MP logo | [Post](https://github.com/mpaulosky/IssueManager/blob/main/docs/blogs/2026-11-01-pr-337-chore-update-favicon-to-the-mp-logo.md) |
| [v0.0.86](https://github.com/mpaulosky/IssueManager/releases/tag/v0.0.86) | 2026-10-26 | chore: Re-apply the repo-ci-baseline Template | [Post](https://github.com/mpaulosky/IssueManager/blob/main/docs/blogs/2026-10-26-pr-332-chore-re-apply-the-repo-ci-baseline-template.md) |
| [v0.0.85](https://github.com/mpaulosky/IssueManager/releases/tag/v0.0.85) | 2026-10-26 | chore: Re-apply the repo-ci-baseline Template | [Post](https://github.com/mpaulosky/IssueManager/blob/main/docs/blogs/2026-10-26-pr-330-chore-re-apply-the-repo-ci-baseline-template.md) |
| [v0.0.84](https://github.com/mpaulosky/IssueManager/releases/tag/v0.0.84) | 2026-10-26 | fix(sandcastle): Run the YAML, workflow and shell lints in the sandbox check | [Post](https://github.com/mpaulosky/IssueManager/blob/main/docs/blogs/2026-10-26-pr-329-fix-sandcastle-run-the-yaml-workflow-and-shell-lints-in-the-sandbox-check.md) |
| [v0.0.83](https://github.com/mpaulosky/IssueManager/releases/tag/v0.0.83) | 2026-10-26 | chore: Re-apply the repo-ci-baseline Template | [Post](https://github.com/mpaulosky/IssueManager/blob/main/docs/blogs/2026-10-26-pr-328-chore-re-apply-the-repo-ci-baseline-template.md) |
| [v0.0.82](https://github.com/mpaulosky/IssueManager/releases/tag/v0.0.82) | 2026-10-26 | chore(sandcastle): Add the names the local review and the Owned modules read | [Post](https://github.com/mpaulosky/IssueManager/blob/main/docs/blogs/2026-10-26-pr-326-chore-sandcastle-add-the-names-the-local-review-and-the-owned-modules-read.md) |
| [v0.0.81](https://github.com/mpaulosky/IssueManager/releases/tag/v0.0.81) | 2026-10-26 | chore(sandcastle): Migrate to the Baseline Template's full pipeline | [Post](https://github.com/mpaulosky/IssueManager/blob/main/docs/blogs/2026-10-26-pr-324-chore-sandcastle-migrate-to-the-baseline-template-s-full-pipeline.md) |

<!-- RELEASES_END -->

[All releases →](https://github.com/mpaulosky/IssueManager/releases)
