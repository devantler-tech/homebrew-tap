#!/usr/bin/env bash
# Print true for ordinary discovery or for a Cask push that left an updater PR behind.
# The push check is read-only. The existing updater still decides which release is current.
set -euo pipefail

repo=$1
case "$2" in
schedule | workflow_dispatch)
	echo true
	exit 0
	;;
push) ;;
*) exit 2 ;;
esac

# Only updates that the tap's Apps opened and signed can trigger another run of Homebrew.
trusted='def bot: .type == "Bot" and
  ((.login == "botantler-1[bot]" and .id == 185060876) or
   (.login == "botantler-2[bot]" and .id == 296234498));'
candidates="$(gh api --paginate "repos/$repo/pulls?state=open&base=main&per_page=100" |
	jq -sr --arg repo "$repo" "$trusted"'
    if length == 0 or any(.[]; type != "array") then error("unreadable pull requests") else . end |
    .[][] |
    select(.state == "open" and .base.ref == "main" and .draft == false and .auto_merge != null) |
    select(.head.repo.full_name == $repo and (.user | bot)) |
    select(.head.ref | test("^bump-(ksail(-pair)?|world-at-ruin)-[0-9]+([.][0-9]+)*\\z")) |
    select((.number | type == "number" and . > 0 and . == floor) and (.head.sha | test("^[0-9a-f]{40}\\z"))) |
    [.number, .head.sha] | @tsv')"

while read -r number sha; do
	[ -n "$number" ] || continue
	owned="$(gh api --paginate "repos/$repo/pulls/$number/commits?per_page=100" |
		jq -sr --arg sha "$sha" "$trusted"'
      if length == 0 or any(.[]; type != "array") then error("unreadable commits") else . end |
      add | (last.sha == $sha and all(.[]; (.author | bot) and .commit.verification.verified == true))')"
	[ "$owned" = true ] || continue
	behind="$(gh api "repos/$repo/compare/main...$sha" --jq .behind_by)"
	[[ "$behind" =~ ^[0-9]+$ ]] || exit 1
	if [ "$behind" != 0 ]; then
		echo true
		exit 0
	fi
done <<<"$candidates"
echo false
