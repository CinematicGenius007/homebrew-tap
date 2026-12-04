#!/usr/bin/env bash
# CI only: link this checkout as the tap, then style-check, install and test packages.
#   scripts/verify.sh Formula/foo.rb Casks/bar.rb
set -euo pipefail
[ "${CI:-}" = true ] || { echo "refusing to run outside CI: it installs packages" >&2; exit 1; }
[ "$#" -gt 0 ] || { echo "nothing to verify"; exit 0; }

taps="$(brew --repository)/Library/Taps/cinematicgenius007"
mkdir -p "$taps"
ln -sfn "$PWD" "$taps/homebrew-tap"
brew trust cinematicgenius007/tap

brew style "$@"
for file in "$@"; do
  name="$(basename "$file" .rb)"
  case "$file" in
    Formula/*)
      brew install "cinematicgenius007/tap/$name"
      brew test "cinematicgenius007/tap/$name"
      ;;
    Casks/*) brew install --cask "cinematicgenius007/tap/$name" ;;
  esac
done
