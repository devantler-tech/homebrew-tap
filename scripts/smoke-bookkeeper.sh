#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 || $# -gt 3 ]]; then
	echo 'usage: smoke-bookkeeper.sh <base-sha> <head-sha> [brew executable]' >&2
	exit 2
fi

base_sha="$1"
head_sha="$2"
brew="${3:-brew}"
manifest="$(mktemp)"
trap 'rm -f "$manifest"' EXIT
bash scripts/changed-casks.sh "$base_sha" "$head_sha" "$manifest"

# Scope the smoke test to Bookkeeper and changes to the check itself. The Cask scope
# already validated both SHAs and their merge base.
scope="$(cat "$manifest")"
if ! grep -Fxq 'Casks/bookkeeper.rb' <<< "$scope"; then
	smoke_changes="$(git diff --name-only "$base_sha...$head_sha" -- scripts/smoke-bookkeeper.sh .github/workflows/ci.yaml)"
	if [[ -z "$smoke_changes" ]]; then
		echo 'Bookkeeper Cask and smoke check are unchanged.'
		exit 0
	fi
fi

# Keep the tap at the checked-out revision throughout Homebrew's install.
export HOMEBREW_NO_AUTO_UPDATE=1
checkout="$(pwd -P)"
tap_dir="$("$brew" --repository)/Library/Taps/devantler-tech/homebrew-tap"
if [[ ! -e "$tap_dir" && ! -L "$tap_dir" ]]; then
	mkdir -p "$(dirname "$tap_dir")"
	ln -s "$checkout" "$tap_dir"
fi
if [[ ! "$tap_dir" -ef "$checkout" ]]; then
	echo '::error::The tap must point to the workflow checkout.' >&2
	exit 1
fi

binary="$("$brew" --prefix)/bin/bookkeeper"
if [[ -e "$binary" || -L "$binary" ]]; then
	echo '::error::The Bookkeeper binary path must be empty before installation.' >&2
	exit 1
fi

cask='devantler-tech/tap/bookkeeper'
"$brew" trust --cask "$cask"
"$brew" install --cask "$cask"
if ! help_output="$("$binary" --help 2>&1)"; then
	echo '::error::The installed Bookkeeper failed to run with --help.' >&2
	exit 1
fi
if ! grep -Eq '(^|[[:blank:]])collect-vouchers([[:blank:]]|$)' <<< "$help_output"; then
	echo '::error::Bookkeeper help is missing the collect-vouchers command.' >&2
	exit 1
fi
