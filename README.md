# CinematicGenius007/tap

Homebrew tap for my projects.

```sh
brew install CinematicGenius007/tap/<name>          # command-line tool
brew install --cask CinematicGenius007/tap/<name>   # macOS app
```

Use the full name: Homebrew 6+ only loads third-party packages you trust, and a full-name
install trusts that one package.

The apps are not notarized by Apple. After the first blocked launch, open
**System Settings → Privacy & Security → Open Anyway**.

## How it works

<!-- ondine:eNotjbsSgjAQRXu_4g6lovyBMwo-CivbDMUCq6AJyeQhw98bHu2ec-6-pB7qlqzH47kBTsJY_eHaw7LRJfZ7JCa4Fr8tPL2TeDjiLG6dv4cqOpLJcRnDXATTkOfDqGSKVgcrxyW3TI2DjMz5tZ_8mXW98yQldphoCt9yj1or1a1qIa7aqiApA_UNcnJfl03_irmvLA9YR5bgIoJjW_4Bld1CvA -->
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://ondine.sh/eNotjbsSgjAQRXu_4g6lovyBMwo-CivbDMUCq6AJyeQhw98bHu2ec-6-pB7qlqzH47kBTsJY_eHaw7LRJfZ7JCa4Fr8tPL2TeDjiLG6dv4cqOpLJcRnDXATTkOfDqGSKVgcrxyW3TI2DjMz5tZ_8mXW98yQldphoCt9yj1or1a1qIa7aqiApA_UNcnJfl03_irmvLA9YR5bgIoJjW_4Bld1CvA.svg?scheme=dark">
  <img alt="Mermaid flowchart diagram" src="https://ondine.sh/eNotjbsSgjAQRXu_4g6lovyBMwo-CivbDMUCq6AJyeQhw98bHu2ec-6-pB7qlqzH47kBTsJY_eHaw7LRJfZ7JCa4Fr8tPL2TeDjiLG6dv4cqOpLJcRnDXATTkOfDqGSKVgcrxyW3TI2DjMz5tZ_8mXW98yQldphoCt9yj1or1a1qIa7aqiApA_UNcnJfl03_irmvLA9YR5bgIoJjW_4Bld1CvA.svg?scheme=light">
</picture>
<!-- /ondine -->

*The tap pulls from releases, so project repos hold no token for this repo.*

## Add a project

1. Release it. For a CLI without a release workflow, copy
   [`templates/project-release.yml`](templates/project-release.yml) to the project's
   `.github/workflows/release.yml`.
2. Here: `scripts/tap.py new <name> <owner/repo> [--type formula|cask|release-cask]`, then edit
   `packages/<name>.toml`.
3. Commit and push. After the project has a release, run `gh workflow run update.yml`
   or wait for the hourly run.

| Project ships | Type | Gatekeeper prompt |
| --- | --- | --- |
| CLI binary | `formula` | none: formula downloads are not quarantined |
| `.app` in dmg/zip | `cask` | once, "Open Anyway" |
| its own `.rb` cask | `release-cask` | depends on the app |

## Rules

- Release repos and assets must be public.
- Tags are `vMAJOR.MINOR.PATCH`. Drafts and prereleases are ignored.
- Never edit generated files in `Formula/` or `Casks/`; edit the manifest. If only the
  manifest changed, run the update workflow.
- Apple Silicon needs at least an ad-hoc signature. Rust, Go and Zig builds made on macOS get
  one from the linker; Tauri needs `APPLE_SIGNING_IDENTITY=-`.
- Casks do not strip the quarantine flag. `--no-quarantine` is gone from Homebrew, and doing it
  in a cask script would switch off a user's protection without asking.
- GitHub disables scheduled workflows in a public repo after 60 days without activity.
  Re-enable with `gh workflow enable update.yml`.

## Local checks

```sh
python3 -m unittest discover -s tests
python3 scripts/tap.py update        # GITHUB_TOKEN=$(gh auth token) avoids rate limits
brew style Formula Casks
```
