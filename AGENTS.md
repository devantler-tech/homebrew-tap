# AGENTS.md

## Project overview

`devantler-tech/homebrew-tap` is the **Homebrew tap** for devantler-tech tools — installable via `brew tap devantler-tech/tap`. Its Casks distribute Bookkeeper, the `ksail` CLI, the `ksail-desktop` app, and the World at Ruin game. Users install with `brew install --cask devantler-tech/tap/<cask>`.

## Structure

- `Casks/bookkeeper.rb` — Cask for the `bookkeeper` CLI (macOS and Linux, amd64 and arm64). Kept up to date by `bump-casks.yaml`.
- `Casks/ksail.rb` — Cask for the `ksail` CLI binary (macOS arm64, Linux amd64/arm64). Kept up to date by `bump-casks.yaml`.
- `Casks/ksail-desktop.rb` — Cask for the `KSail.app` desktop app (macOS arm64). Kept up to date by `bump-casks.yaml`.
- `Casks/world-at-ruin.rb` — Cask for World at Ruin (macOS universal, Apple Silicon and Intel). Kept up to date by `bump-casks.yaml`.
- `README.md` — tap landing page: a Cask/Description table and install instructions.
- `.github/workflows/ci.yaml` — runs `brew audit --strict --online` on every Cask (macOS), loads the whole tap on every OS and architecture with `brew readall --os=all --arch=all`, and aggregates the results into the required-checks gate (`devantler-tech/.github/actions/aggregate-job-checks`) on `pull_request` and `merge_group`. The required aggregate also demands a successful full
  MegaLinter scan.
- `.github/workflows/todos.yaml` — scans pushed-to-`main` commits for TODO comments and files issues.
- `.github/workflows/bump-casks.yaml` — runs `brew livecheck` hourly or on demand. After a Cask change on `main`, `scripts/cask-update-needed.sh` also starts a check if an open, signed updater PR with auto-merge enabled fell behind. The App token lets tap CI run.
- `.github/workflows/style-drift.yaml` — runs `brew style` on every Cask on `main` after each merge and daily, and keeps one issue open while any Cask fails.
- `.github/dependabot.yaml` — daily `github-actions` dependency updates.
- `scripts/bump-casks.sh` — generates updates with `brew bump-cask-pr --write-only`. The KSail CLI
  and desktop publish atomically in one GitHub-signed commit on `bump-ksail-<version>`; retries can
  complete an existing CLI-only branch. If that legacy CLI update already merged,
  `bump-ksail-pair-<version>` recovers the missing sibling instead. The script never arms
  auto-merge for a pair, and disarms it on an older branch that becomes one. The shared auto-merge
  workflow arms it instead: it accepts the updater's pull requests from any `bump-*` branch,
  recovery included, so a pair merges without a review once the required checks pass. That workflow
  does not read the title, files or commits. If it leaves a pair unmerged, run the monorepo's
  `programmed-bot-review-exemption.sh` before merging by hand: when that exempts the pair, merge
  that exact head directly; otherwise, as for a recovery branch or a pair someone else changed, get
  a normal review first. Other Casks retain their signed contents-API commits and native auto-merge.
  Once the newer pull request is open, it closes the updater's own open pull requests for older
  versions of that Cask, once main has a newer version it closes any still left, and it leaves open
  any that carry someone else's commit. When an open update is behind main, it asks GitHub to merge
  main into it and carries on from there in the next run. A conflict fails the run. If a newer
  release is already available, the updater opens its replacement before closing the older PR.
  Unresolved versions, failed generation, publication or required auto-merge fail the run.
- `scripts/changed-casks.sh` — lists the Casks a pull request or merge group adds or modifies, which is what the style gate checks.
- `scripts/smoke-bookkeeper.sh` — installs the candidate Bookkeeper Cask and exercises its help command on hosted macOS and Linux when the Cask or its CI validation changes.
- `scripts/cask-version-order.sh` — refuses a pull request or merge group that moves a changed Cask to an older version than the branch it merges into, or a prerelease over the stable version it precedes; an unreadable version fails. CI runs it as `🔢 Cask version order`, part of the required-checks gate, so a retried older release run cannot downgrade a Cask.
- `test/*.test.sh` — hermetic regression tests for the scripts above; run on Linux by the `ci.yaml` `🧪 Test scripts` job on every PR.

Each Cask carries `version`, `sha256` and `url` pointing at its product's GitHub release asset,
a `livecheck` using `strategy :github_latest`, and a `binary` or `app` stanza. Bookkeeper and
the KSail Casks select platform-specific assets. World at Ruin uses a universal macOS archive.
The KSail and World at Ruin Casks use post-install handling for macOS quarantine. Bookkeeper
uses the standard Homebrew install. Start human contributions with [CONTRIBUTING.md](CONTRIBUTING.md).

## Validation

CI runs `brew audit --strict --online` on every Cask and blocks merge on failure. Its livecheck
version check runs only on the Casks the pull request or merge group adds or modifies: on any other
Cask it only says that product has a newer release, which the hourly bump catches up on, and
checking it everywhere deadlocked two bump PRs opened in the same hour. It also runs a check-only
`brew style` gate (`style-casks` in `ci.yaml`) on the Casks the pull request or merge group adds or
modifies, so a change that touches no Cask cannot fail on another Cask's style. Nothing autocorrects
in CI: `brew bump-cask-pr` runs `brew style --fix` before `bump-casks.sh` commits a bump, and a
human PR fixes its own style. `style-drift.yaml` checks every Cask on `main`, because a new Homebrew
release can bring a cop that flags a Cask nobody changed. Audit and style judge only the runner's
own platform, but `brew tap` loads every Cask for every OS and architecture and refuses the whole
tap when one variant fails to load (devantler-tech/ksail#7034), so `load-casks` runs
`brew readall --os=all --arch=all devantler-tech/tap` on every pull request, drafts included.
Homebrew skips a tap it does not trust and still exits 0, so the job trusts the tap explicitly and
fails on any skip notice. When the Bookkeeper Cask or its CI validation changes, the macOS and
Linux jobs install it from the checkout and run `bookkeeper --help`. `brew audit` refuses to load
a Cask from an untrusted tap, so
`audit-casks` trusts the tap too, and its self-test passes only when the audit itself reports the
broken fixture's known defect. Every macOS job runs `brew update` first, so audit and style judge
with current Homebrew rather than whichever version the runner image bundles (#2039). Validate
locally:

- If `brew` is available: `brew style ./Casks/<cask>.rb`, `brew audit --strict --online --cask <cask>`, and `brew readall --os=all --arch=all devantler-tech/tap` with the tap trusted.
- Otherwise: `ruby -c Casks/<cask>.rb` for a syntax check, plus a careful manual read.

Keep each Cask in a layout `brew bump-cask-pr` can rewrite. The ksail Cask uses one root `version`, a per-platform `sha256 arm:, arm64_linux:, x86_64_linux:` and an `#{os}_#{arch}` URL, because `bump-cask-pr` skips a `sha256` nested two levels deep (`on_linux` → `on_arm`).

## Maintenance (Agentic Engineer)

These conventions guide the autonomous **Agentic Engineer** — and any agentic tool — doing
repository maintenance. The **shared** cross-repo conventions (autonomy and promotion, the trust
gate, untrusted input, per-run worktrees, Conventional-Commit titles, root-cause fixing, the
AI-disclosure line) are defined centrally in the devantler-tech monorepo `AGENTS.md` and apply here
too. **Read them there rather than from a copy** — this section deliberately keeps only what is
specific to this tap, because a restatement of the shared rules drifts silently as they change.

**The tap bumps Casks itself.** `brew livecheck` reads each product's
latest GitHub release. KSail's CLI and desktop share one `bump-ksail-<version>` PR titled
`chore(cask): update KSail CLI and desktop to v<version>`; both resolve the same release and are
generated before either is published. Other Casks keep one `bump-<cask>-<version>` PR each. Retries
resume partial updater progress, and deliberately closed updates are preserved. Products no longer
write to the tap. **Do NOT hand-edit version/sha to chase a release**: the next hourly run does it
with checksums Homebrew computed. Your job is Cask *correctness/hygiene*, not version bumps.

A bump PR points at a release GitHub already lists as latest, so it is never a draft fence: it follows the normal readiness and merge gates.

**Recommended local validation before any PR:** CI runs `brew audit --strict --online` and the check-only `style-casks` gate and blocks on both — still validate locally first: `brew style ./Casks/<cask>.rb` and `brew audit --strict --online --cask <cask>` if `brew` is available; else `ruby -c Casks/<cask>.rb` + a careful read.

**Maintenance tasks:**
- **Triage** new issues/PRs (e.g. an install-failure report → investigate the Cask).
- **Cask hygiene** (clear, low-risk only): deprecated Homebrew DSL, broken `homepage`/`url`, bad `desc`/license, lint/style failures, dead Casks, README-table drift → draft PR. NOT speculative version bumps.
- **CI/workflow health:** keep the tap's CI green and tidy.
- **Maintain your own PRs:** fix CI you caused, resolve conflicts.
