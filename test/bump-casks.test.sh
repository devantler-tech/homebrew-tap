#!/usr/bin/env bash
# Hermetic regression tests for scripts/bump-casks.sh. `brew` and `gh` are stubs on PATH, so
# nothing reaches the network, Homebrew or GitHub.
# Checks are eval'd strings, so their variables expand at check time, not here.
# shellcheck disable=SC2016,SC2034,SC2329
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
script="$here/../scripts/bump-casks.sh"
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT
fail=0

# new_fixture <name> <livecheck-json>: a git tap checkout plus brew/gh stubs that log their calls.
new_fixture() {
	local root="$scratch/$1"
	mkdir -p "$root/tap/Casks" "$root/bin"
	printf 'cask "ksail" do\n  version "1.0.0"\nend\n' >"$root/tap/Casks/ksail.rb"
	git -C "$root/tap" init -q
	git -C "$root/tap" add Casks/ksail.rb
	git -C "$root/tap" -c user.name=t -c user.email=t@example.invalid -c commit.gpgsign=false commit -q -m fixture
	printf '%s' "$2" >"$root/livecheck.json"
	: >"$root/calls"

	cat >"$root/bin/brew" <<STUB
#!/usr/bin/env bash
printf 'brew %s\n' "\$*" >>"$root/calls"
case "\$1" in
  --repository) printf '%s\n' "$root/tap" ;;
  livecheck) cat "$root/livecheck.json"; exit "\${BREW_LIVECHECK_EXIT:-0}" ;;
  bump-cask-pr)
    [ "\${BREW_BUMP_EXIT:-0}" = 0 ] || exit "\$BREW_BUMP_EXIT"
    cask="\${@: -1}"; cask="\${cask##*/}"
    [ "\${BREW_FAIL_CASK:-}" != "\$cask" ] || exit 1
    sed -i.bak 's/1.0.0/2.0.0/' "$root/tap/Casks/\$cask.rb" && rm -f "$root/tap/Casks/\$cask.rb.bak" ;;
  *) echo "unexpected brew call: \$*" >&2; exit 9 ;;
esac
STUB
	cat >"$root/bin/gh" <<STUB
#!/usr/bin/env bash
printf 'gh %s\n' "\$*" >>"$root/calls"
case "\$*" in
  "api repos/o/r/branches/"*) [ "\${GH_BRANCH_EXISTS:-0}" = 1 ] ;;
  "api repos/o/r/contents/"*"--jq .sha")
    path="\${2#repos/o/r/contents/}"; path="\${path%%\?*}"
    if [ -f "$root/moved" ]; then
      jq -r --arg path "\$path" '.tree[] | select(.path == \$path) | .sha' "$root/tree.json"
    elif [ -f "$root/commit.json" ]; then
      jq -jr --arg path "\$path" '.variables.input.fileChanges.additions[] | select(.path == \$path) | .contents | @base64d' "$root/commit.json" | git hash-object --stdin
    elif [ -f "$root/tap/Casks/ksail-desktop.rb" ]; then
      if [ "\${GH_ADAPTED:-0}" = 1 ]; then
        echo 4444444444444444444444444444444444444444
      else
        git -C "$root/tap" rev-parse "HEAD:\$path"
      fi
    else
      echo "\${GH_BLOB:-2222222222222222222222222222222222222222}"
    fi ;;
  "api repos/o/r/git/ref/heads/"*) echo 3333333333333333333333333333333333333333 ;;
  "api repos/o/r/pulls?head=o:bump-ksail-desktop-"*"&state=all "*) echo "\${GH_DESKTOP_PRS:-[]}" ;;
  "api repos/o/r/pulls?head=o:bump-ksail-pair-"*"&state=all "*) echo "\${GH_RECOVERY_PRS:-[]}" ;;
  "api repos/o/r/pulls?head=o:"*"&state=all "*) [ "\${GH_PRS_EXIT:-0}" = 0 ] || exit 1; echo "\${GH_PRS:-[]}" ;;
  "api repos/o/r/pulls?head=o:"*"&state=open --jq .[0].number"*) echo "\${GH_NEWER-12}" ;;
  "api --paginate repos/o/r/pulls?state=open"*) [ "\${GH_OPEN_EXIT:-0}" = 0 ] || exit 1; printf '%s\n' "\${GH_OPEN:-}" ;;
  "api --paginate repos/o/r/pulls/"*"/commits"*) printf '%s\n' "\${GH_COMMIT_AUTHORS-botantler-1[bot]}" ;;
  "pr close "*) [ "\${GH_CLOSE_EXIT:-0}" = 0 ] ;;
  "api repos/o/r/pulls?head=o:"*"&state=open --jq .[0].created_at"*) echo 2026-01-01T12:00:00Z ;;
  "api repos/o/r/pulls?head=o:"*"&state=open "*) echo PR_kwNODE ;;
  "api repos/o/r/compare/"*)
    [ "\${GH_COMPARE_EXIT:-0}" = 0 ] || exit 1
    printf '{"behind_by":%s,"total_commits":%s,"commits":[{"author":{"login":"%s"},"commit":{"message":"%s","committer":{"date":"%s"}}}],"files":[{"filename":"%s"}]}\\n' \\
      "\${GH_BEHIND:-0}" "\${GH_TOTAL_COMMITS:-1}" "\${GH_COMMIT_AUTHOR:-botantler-1[bot]}" "\${GH_COMMIT_SUBJECT:-chore(cask): update \$([ -f "$root/tap/Casks/ksail-desktop.rb" ] && echo "KSail CLI and desktop" || echo ksail) to v2.0.0}" "\${GH_COMMIT_DATE:-2026-01-01T12:00:05Z}" "\${GH_CHANGED_FILE:-Casks/ksail.rb}" ;;
  "api repos/o/r/git/trees --input -"*) cat >"$root/tree.json"; echo 5555555555555555555555555555555555555555 ;;
  "api repos/o/r/git/commits --input -"*) cat >"$root/rebuilt.json"; echo "\${GH_REBUILT-6666666666666666666666666666666666666666}" ;;
  "api repos/o/r --jq .node_id") echo R_node ;;
  "api graphql "*updateRefs*) [ "\${GH_MOVE_EXIT:-0}" = 0 ] && : >"$root/moved" ;;
  "api graphql --input -"*)
    cat >"$root/commit.json"
    [ "\${GH_COMMIT_EXIT:-0}" = 0 ] ;;
  "api graphql "*) [ "\${GH_MERGE_EXIT:-0}" = 0 ] ;;
  *) exit 0 ;;
esac
STUB
	chmod +x "$root/bin/brew" "$root/bin/gh"
	printf '%s' "$root"
}

run() {
	local root=$1
	shift
	(cd "$root" && env "$@" PATH="$root/bin:$PATH" bash "$script" o/r devantler-tech/tap) >"$root/out" 2>&1
}

check() {
	if eval "$2"; then
		echo "PASS: $1"
	else
		echo "FAIL: $1"
		fail=1
	fi
}

outdated='[{"cask":"ksail","version":{"current":"1.0.0","latest":"2.0.0","outdated":true}}]'

root="$(new_fixture bump "$outdated")"
status=0
run "$root" || status=$?
expected="$(printf 'cask "ksail" do\n  version "2.0.0"\nend\n' | base64 | tr -d '\n')"
check "an outdated cask exits 0" '[ "$status" = 0 ]'
check "it bumps through bump-cask-pr" 'grep -qx "brew bump-cask-pr --write-only --version 2.0.0 devantler-tech/tap/ksail" "$root/calls"'
generated="$(git -C "$root/tap" rev-parse HEAD)"
check "it branches from the revision it bumped, not a later main" 'grep -q "^gh api -X POST repos/o/r/git/refs -f ref=refs/heads/bump-ksail-2.0.0 -f sha=$generated" "$root/calls" && ! grep -q "git/ref/heads/main" "$root/calls"'
check "it reads the branch copy of the cask" 'grep -qx "gh api repos/o/r/contents/Casks/ksail.rb?ref=refs/heads/bump-ksail-2.0.0 --jq .sha" "$root/calls"'
check "it commits the bumped cask with a conventional subject" \
	'grep -qF "gh api -X PUT repos/o/r/contents/Casks/ksail.rb -f branch=bump-ksail-2.0.0 -f message=chore(cask): update ksail to v2.0.0 -f content=$expected -f sha=2222222222222222222222222222222222222222" "$root/calls"'
check "it opens the pull request" 'grep -q "^gh pr create --repo o/r --base main --head bump-ksail-2.0.0 --title chore(cask): update ksail to v2.0.0" "$root/calls"'
check "it arms auto-merge on the opened pull request" 'grep -q "^gh api repos/o/r/pulls?head=o:bump-ksail-2.0.0&state=open" "$root/calls" && grep -q "^gh api graphql --silent -f id=PR_kwNODE -f query=mutation.*enablePullRequestAutoMerge.*SQUASH" "$root/calls"'
check "it leaves the tap checkout clean" 'git -C "$root/tap" diff --quiet'

want="$(printf 'cask "ksail" do\n  version "2.0.0"\nend\n' | git hash-object --stdin)"

root="$(new_fixture resume "$outdated")"
status=0
run "$root" GH_BRANCH_EXISTS=1 GH_BLOB="$want" || status=$?
check "a branch left without a pull request is resumed" '[ "$status" = 0 ] && ! grep -q "^gh api -X" "$root/calls" && grep -q "^gh pr create .*--head bump-ksail-2.0.0" "$root/calls" && grep -q "^gh api graphql" "$root/calls"'

root="$(new_fixture stale "$outdated")"
status=0
run "$root" GH_BRANCH_EXISTS=1 || status=$?
check "a branch without the bump gets the commit, not a second branch" '[ "$status" = 0 ] && ! grep -q "git/refs" "$root/calls" && grep -q "^gh api -X PUT repos/o/r/contents/Casks/ksail.rb -f branch=bump-ksail-2.0.0" "$root/calls"'

root="$(new_fixture open "$outdated")"
status=0
run "$root" GH_BRANCH_EXISTS=1 GH_BLOB="$want" GH_PRS='[{"state":"open","merged_at":null}]' || status=$?
check "an open pull request is re-armed, not reopened" '[ "$status" = 0 ] && ! grep -q "pr create\|^gh api -X" "$root/calls" && grep -q "^gh api graphql" "$root/calls"'

root="$(new_fixture closed "$outdated")"
status=0
run "$root" GH_PRS='[{"state":"closed","merged_at":null}]' || status=$?
check "a version whose pull request was closed is skipped" '[ "$status" = 0 ] && ! grep -q "bump-cask-pr\|pr create\|^gh api -X\|graphql" "$root/calls"'

root="$(new_fixture pr-list-failure "$outdated")"
status=0
run "$root" GH_PRS_EXIT=1 || status=$?
check "an unreadable pull request list fails without bumping" '[ "$status" = 1 ] && ! grep -q "bump-cask-pr" "$root/calls"'

root="$(new_fixture current '[]')"
status=0
run "$root" || status=$?
check "nothing outdated does nothing" '[ "$status" = 0 ] && ! grep -q "bump-cask-pr\|gh " "$root/calls"'

root="$(new_fixture error '[{"cask":"ksail","status":"error","messages":["Unable to get versions"]}]')"
status=0
run "$root" || status=$?
check "a livecheck error fails" '[ "$status" = 1 ] && grep -q "livecheck failed for ksail" "$root/out"'

root="$(new_fixture garbage 'not json')"
status=0
run "$root" || status=$?
check "unreadable livecheck output fails" '[ "$status" != 0 ] && ! grep -q "bump-cask-pr" "$root/calls"'

root="$(new_fixture bad-version '[{"cask":"ksail","version":{"current":"1.0.0","latest":"2.0.0;rm","outdated":true}}]')"
status=0
run "$root" || status=$?
check "an unexpected version is refused" '[ "$status" = 1 ] && ! grep -q "bump-cask-pr\|pr create\|pr close\|^gh api -X\|graphql" "$root/calls"'

root="$(new_fixture bump-failure "$outdated")"
status=0
run "$root" BREW_BUMP_EXIT=1 || status=$?
check "a failed bump fails without touching GitHub" '[ "$status" = 1 ] && ! grep -q "^gh api -X\|pr create" "$root/calls"'

root="$(new_fixture arm-failure "$outdated")"
status=0
run "$root" GH_MERGE_EXIT=1 || status=$?
check "an unarmed pull request fails the run" '[ "$status" = 1 ] && grep -q "could not arm auto-merge" "$root/out"'

root="$(new_fixture partial '[{"cask":"other","status":"error","messages":["Unable to get versions"]},{"cask":"ksail","version":{"current":"1.0.0","latest":"2.0.0","outdated":true}}]')"
status=0
run "$root" BREW_LIVECHECK_EXIT=1 || status=$?
check "a failing livecheck still bumps the other Casks and fails the run" '[ "$status" = 1 ] && grep -q "livecheck failed for other" "$root/out" && grep -q "^gh pr create" "$root/calls"'

pair='[{"cask":"ksail","version":{"current":"1.0.0","latest":"2.0.0","outdated":true}},{"cask":"ksail-desktop","version":{"current":"1.0.0","latest":"2.0.0","outdated":true}},{"cask":"world-at-ruin","version":{"current":"1.0.0","latest":"1.0.0","outdated":false}}]'

pair_fixture() {
	local root
	root="$(new_fixture "$1" "$2")"
	printf 'cask "ksail-desktop" do\n  version "1.0.0"\nend\n' >"$root/tap/Casks/ksail-desktop.rb"
	printf 'cask "world-at-ruin" do\n  version "1.0.0"\nend\n' >"$root/tap/Casks/world-at-ruin.rb"
	git -C "$root/tap" add Casks/ksail-desktop.rb Casks/world-at-ruin.rb
	git -C "$root/tap" -c user.name=t -c user.email=t@example.invalid -c commit.gpgsign=false commit -q -m siblings
	printf '%s' "$root"
}

root="$(pair_fixture pair "$pair")"
status=0
run "$root" || status=$?
check "one shared release opens one PR with an atomic pair commit" \
	'[ "$status" = 0 ] && [ "$(grep -c "^gh pr create " "$root/calls")" = 1 ] && jq -e '\''[.variables.input.fileChanges.additions[].path] | sort == ["Casks/ksail-desktop.rb", "Casks/ksail.rb"]'\'' "$root/commit.json" >/dev/null'
check "the pair retains Homebrew output and leaves the unrelated cask unchanged" \
	'jq -e '\''all(.variables.input.fileChanges.additions[]; (.contents | @base64d | contains("version \"2.0.0\"")))'\'' "$root/commit.json" >/dev/null && ! grep -q "bump-cask-pr.*world-at-ruin" "$root/calls" && git -C "$root/tap" diff --quiet'
check "the pair commit fences the branch head" \
	'jq -e '\''.variables.input.expectedHeadOid == "3333333333333333333333333333333333333333" and .variables.input.branch.branchName == "bump-ksail-2.0.0"'\'' "$root/commit.json" >/dev/null'

root="$(pair_fixture pair-resume "$pair")"
status=0
run "$root" GH_BRANCH_EXISTS=1 GH_PRS='[{"state":"open","merged_at":null,"auto_merge":{"merge_method":"squash"}}]' || status=$?
check "an existing single-cask branch is repaired with both files without a second PR" \
	'[ "$status" = 0 ] && [ -f "$root/commit.json" ] && ! grep -q "git/refs\|pr create" "$root/calls" && jq -e '\''.variables.input.fileChanges.additions | length == 2'\'' "$root/commit.json" >/dev/null'
check "a repaired pair disarms old auto-merge and requires normal review" \
	'grep -q "disablePullRequestAutoMerge" "$root/calls" && ! grep -q "enablePullRequestAutoMerge" "$root/calls"'

root="$(pair_fixture pair-failure "$pair")"
status=0
run "$root" BREW_FAIL_CASK=ksail-desktop || status=$?
check "a failed sibling generation publishes neither cask and preserves the checkout" \
	'[ "$status" = 1 ] && ! grep -q "^gh api -X\|graphql\|pr create" "$root/calls" && git -C "$root/tap" diff --quiet'

root="$(pair_fixture pair-cas "$pair")"
status=0
run "$root" GH_COMMIT_EXIT=1 || status=$?
check "a rejected atomic commit opens and arms no PR" \
	'[ "$status" != 0 ] && ! grep -q "pr create\|enablePullRequestAutoMerge" "$root/calls"'

root="$(pair_fixture pair-closed "$pair")"
status=0
run "$root" GH_DESKTOP_PRS='[{"state":"closed","merged_at":null}]' || status=$?
check "a deliberately closed sibling update is not republished through the pair" \
	'[ "$status" = 0 ] && ! grep -q "bump-cask-pr\|pr create\|graphql" "$root/calls"'

root="$(pair_fixture pair-unknown "$outdated")"
status=0
run "$root" || status=$?
check "unknown sibling release metadata cannot publish half a release" \
	'[ "$status" = 1 ] && ! grep -q "bump-cask-pr\|pr create\|graphql" "$root/calls"'

partial_pair='[{"cask":"ksail","version":{"current":"2.0.0","latest":"2.0.0","outdated":false}},{"cask":"ksail-desktop","version":{"current":"1.0.0","latest":"2.0.0","outdated":true}}]'
current_cli_fixture() {
	local root
	root="$(pair_fixture "$1" "$partial_pair")"
	sed -i.bak 's/1.0.0/2.0.0/' "$root/tap/Casks/ksail.rb"
	rm -f "$root/tap/Casks/ksail.rb.bak"
	git -C "$root/tap" add Casks/ksail.rb
	git -C "$root/tap" -c user.name=t -c user.email=t@example.invalid -c commit.gpgsign=false commit -q -m already-current
	printf '%s\n' "$root"
}
root="$(current_cli_fixture pair-current-sibling)"
status=0
run "$root" || status=$?
check "an already current sibling is included without asking Homebrew to bump it again" \
	'[ "$status" = 0 ] && ! grep -q "bump-cask-pr.*tap/ksail$" "$root/calls" && jq -e '\''all(.variables.input.fileChanges.additions[]; (.contents | @base64d | contains("version \"2.0.0\"")))'\'' "$root/commit.json" >/dev/null'

root="$(current_cli_fixture pair-merged-legacy)"
status=0
run "$root" GH_PRS='[{"state":"closed","merged_at":"2026-11-01T00:00:00Z"}]' || status=$?
check "a merged legacy CLI update does not suppress the missing desktop update" \
	'[ "$status" = 0 ] && grep -q "pr create.*--head bump-ksail-pair-2.0.0" "$root/calls" && jq -e '\''.variables.input.branch.branchName == "bump-ksail-pair-2.0.0"'\'' "$root/commit.json" >/dev/null'

root="$(pair_fixture pair-dirty "$pair")"
printf '# local work\n' >>"$root/tap/Casks/ksail.rb"
status=0
run "$root" || status=$?
check "local cask edits are preserved rather than reset by generation" \
	'[ "$status" = 1 ] && grep -q "# local work" "$root/tap/Casks/ksail.rb" && ! grep -q "bump-cask-pr\|gh " "$root/calls"'

root="$(pair_fixture pair-adapted "$pair")"
status=0
run "$root" GH_BRANCH_EXISTS=1 GH_ADAPTED=1 || status=$?
check "a remote cask adaptation is preserved rather than overwritten" \
	'[ "$status" = 1 ] && [ ! -f "$root/commit.json" ] && ! grep -q "pr create\|enablePullRequestAutoMerge" "$root/calls"'

# An update that a newer release made unmergeable is closed, and nothing else is (#2608).
pr() { printf '{"number":%s,"ref":"%s","from":"%s","login":"%s"}\n' "$1" "$2" "${3-o/r}" "${4-botantler-2[bot]}"; }
closed() { sed -n 's/^gh pr close \([0-9]*\) .*/\1/p' "$root/calls" | tr '\n' ' '; }
open="$(
	pr 1 bump-ksail-1.9.9
	pr 2 bump-ksail-1.10.0
	pr 3 bump-ksail-2.0.0
	pr 4 bump-ksail-10.0.0
	pr 5 bump-ksail-desktop-1.9.9
	pr 6 bump-ksail-pair-1.9.9
	pr 7 bump-ksail-1.9.9 fork/r
	pr 8 bump-ksail-1.9.9 o/r someone
	pr 9 bump-world-at-ruin-1.9.9
	pr 10 my-bump-ksail-1.9.9
	pr 11 bump-ksail-next
)"
root="$(pair_fixture superseded "$pair")"
status=0
run "$root" GH_OPEN="$open" || status=$?
check "every older update of the same Cask is closed, and only those" '[ "$status" = 0 ] && [ "$(closed)" = "1 2 5 6 " ]'
check "the close names the newer pull request" 'grep -q "^gh pr close 1 --repo o/r --comment Superseded by #12, which updates this Cask to v2.0.0.$" "$root/calls"'
check "the newer pull request exists before an older one is closed" \
	'[ "$(grep -n "^gh pr create" "$root/calls" | cut -d: -f1)" -lt "$(grep -n "^gh pr close" "$root/calls" | head -1 | cut -d: -f1)" ]'

war='[{"cask":"world-at-ruin","version":{"current":"1.0.0","latest":"2.0.0","outdated":true}}]'
root="$(pair_fixture superseded-single "$war")"
status=0
run "$root" GH_OPEN="$open" || status=$?
check "a single Cask closes only its own older update and is still armed" '[ "$status" = 0 ] && [ "$(closed)" = "9 " ] && grep -q enablePullRequestAutoMerge "$root/calls"'

root="$(pair_fixture superseded-adapted "$pair")"
status=0
run "$root" GH_OPEN="$(pr 1 bump-ksail-1.9.9)" GH_COMMIT_AUTHORS=$'botantler-1[bot]\nsomeone' || status=$?
check "an older update carrying someone else's commit stays open" '[ "$status" = 0 ] && [ -z "$(closed)" ] && grep -q "#1: leaving it open" "$root/out"'

root="$(pair_fixture superseded-unread-commits "$pair")"
status=0
run "$root" GH_OPEN="$(pr 1 bump-ksail-1.9.9)" GH_COMMIT_AUTHORS= || status=$?
check "an older update with no readable commits stays open" '[ -z "$(closed)" ]'

root="$(pair_fixture superseded-no-newer "$pair")"
status=0
run "$root" GH_OPEN="$open" GH_NEWER= || status=$?
check "nothing is closed when the newer pull request is not open" '[ "$status" = 1 ] && [ -z "$(closed)" ]'

root="$(pair_fixture superseded-list "$pair")"
status=0
run "$root" GH_OPEN_EXIT=1 || status=$?
check "an unreadable pull request list closes nothing and fails the run" '[ "$status" = 1 ] && [ -z "$(closed)" ] && grep -q "could not close the updates" "$root/out"'

root="$(pair_fixture superseded-close-fails "$war")"
status=0
run "$root" GH_OPEN="$open" GH_CLOSE_EXIT=1 || status=$?
check "a failed close fails the run but still arms the newer update" '[ "$status" = 1 ] && grep -q enablePullRequestAutoMerge "$root/calls"'

root="$(pair_fixture superseded-rejected "$pair")"
status=0
run "$root" GH_OPEN="$open" GH_PRS='[{"state":"closed","merged_at":null}]' || status=$?
check "a version a person closed supersedes nothing" '[ "$status" = 0 ] && [ -z "$(closed)" ]'

current='[{"cask":"ksail","version":{"current":"2.0.0","latest":"2.0.0","outdated":false}},{"cask":"world-at-ruin","version":{"current":"1.0.0","latest":"1.0.0","outdated":false}}]'
root="$(pair_fixture superseded-retry "$current")"
status=0
run "$root" GH_OPEN="$open" || status=$?
check "an update left open after its replacement merged is closed on the next run" '[ "$status" = 0 ] && [ "$(closed)" = "1 2 5 6 " ] && grep -q "Superseded: main already has v2.0.0 of this Cask.$" "$root/calls"'

root="$(pair_fixture superseded-retry-fails "$current")"
status=0
run "$root" GH_OPEN="$open" GH_CLOSE_EXIT=1 || status=$?
check "a close that keeps failing keeps failing the run" '[ "$status" = 1 ] && grep -q "ksail 2.0.0 on main supersedes" "$root/out"'

# An open update is kept as one commit on current main, pushed after it opened (#2608).
moved='-f ref=refs/heads/bump-ksail-2.0.0 -f before=3333333333333333333333333333333333333333 -f after=6666666666666666666666666666666666666666 -f query=mutation'
root="$(new_fixture settled "$outdated")"
status=0
run "$root" || status=$?
check "an update on main that was pushed after it opened is not rebuilt" '[ "$status" = 0 ] && ! grep -q "git/trees\|git/commits\|updateRefs" "$root/calls"'

root="$(new_fixture rebuild-opened "$outdated")"
status=0
run "$root" GH_COMMIT_DATE=2026-01-01T11:59:58Z || status=$?
base="$(git -C "$root/tap" rev-parse HEAD)"
base_tree="$(git -C "$root/tap" rev-parse 'HEAD^{tree}')"
check "an update never pushed since it opened is pushed again" '[ "$status" = 0 ] && grep -qF -- "$moved" "$root/calls"'
check "the rebuilt commit holds the generated Cask on top of main" \
	'jq -e --arg tree "$base_tree" --arg want "$want" '\''. == {base_tree: $tree, tree: [{path: "Casks/ksail.rb", mode: "100644", type: "blob", sha: $want}]}'\'' "$root/tree.json" >/dev/null'
check "the rebuilt commit is one commit on main with the update's subject and no author" \
	'jq -e --arg base "$base" '\''. == {message: "chore(cask): update ksail to v2.0.0", tree: "5555555555555555555555555555555555555555", parents: [$base]}'\'' "$root/rebuilt.json" >/dev/null'
check "a rebuilt update is still armed" 'grep -q enablePullRequestAutoMerge "$root/calls"'

root="$(new_fixture rebuild-behind "$outdated")"
status=0
run "$root" GH_BRANCH_EXISTS=1 GH_BLOB="$want" GH_BEHIND=1 GH_PRS='[{"state":"open","merged_at":null}]' || status=$?
check "an open update behind main is rebuilt on it" '[ "$status" = 0 ] && grep -qF -- "$moved" "$root/calls" && ! grep -q "pr create" "$root/calls"'

root="$(pair_fixture rebuild-pair "$pair")"
status=0
run "$root" GH_BEHIND=1 || status=$?
check "a rebuilt KSail update keeps both Casks in one commit" \
	'[ "$status" = 0 ] && grep -qF -- "$moved" "$root/calls" && jq -e '\''[.tree[].path] | sort == ["Casks/ksail-desktop.rb", "Casks/ksail.rb"]'\'' "$root/tree.json" >/dev/null'

# Main changed a Cask after the pair was generated: the old files match neither main nor the new output.
stale=(GH_BRANCH_EXISTS=1 GH_ADAPTED=1 GH_BEHIND=1 'GH_PRS=[{"state":"open","merged_at":null}]')
root="$(pair_fixture rebuild-pair-stale "$pair")"
status=0
run "$root" "${stale[@]}" || status=$?
check "an open pair generated from an older Cask is rebuilt, not taken for a hand edit" \
	'[ "$status" = 0 ] && grep -qF -- "$moved" "$root/calls" && [ ! -f "$root/commit.json" ] && ! grep -q "pr create\|enablePullRequestAutoMerge" "$root/calls"'

root="$(pair_fixture rebuild-pair-edited "$pair")"
status=0
run "$root" "${stale[@]}" GH_COMMIT_SUBJECT="fix(cask): correct the zap stanza" || status=$?
check "an open pair holding an agent's edit under the same bot is preserved" \
	'[ "$status" = 1 ] && ! grep -q "git/commits\|updateRefs" "$root/calls" && [ ! -f "$root/commit.json" ] && grep -q "preserving remote KSail Cask edits" "$root/out"'

root="$(pair_fixture rebuild-pair-unread "$pair")"
status=0
run "$root" "${stale[@]}" GH_COMPARE_EXIT=1 || status=$?
check "an open pair that cannot be compared is left as it is and fails the run" \
	'[ "$status" = 1 ] && ! grep -q "git/commits\|updateRefs" "$root/calls" && [ ! -f "$root/commit.json" ] && grep -q "could not rebuild bump-ksail-2.0.0" "$root/out"'

root="$(new_fixture rebuild-edited "$outdated")"
status=0
run "$root" GH_BEHIND=1 GH_COMMIT_SUBJECT="fix(cask): correct the zap stanza" || status=$?
check "an update holding an agent's edit under the same bot is not rebuilt" '[ "$status" = 0 ] && ! grep -q "git/commits\|updateRefs" "$root/calls" && grep -q "leaving it as it is" "$root/out"'

# An open single-Cask update whose file matches neither main nor Homebrew's output.
edited=(GH_BRANCH_EXISTS=1 GH_BLOB=4444444444444444444444444444444444444444 GH_BEHIND=1 'GH_PRS=[{"state":"open","merged_at":null}]')
root="$(new_fixture rebuild-single-stale "$outdated")"
status=0
run "$root" "${edited[@]}" || status=$?
check "an open update generated from an older Cask is rebuilt, not written over" \
	'[ "$status" = 0 ] && grep -qF -- "$moved" "$root/calls" && ! grep -q "^gh api -X PUT" "$root/calls"'

for foreign in GH_COMMIT_AUTHOR=someone "GH_COMMIT_SUBJECT=fix(cask): correct the zap stanza"; do
	root="$(new_fixture "rebuild-single-${foreign%%=*}" "$outdated")"
	status=0
	run "$root" "${edited[@]}" "$foreign" || status=$?
	check "an open update holding another edit is never written over (${foreign%%=*})" \
		'[ "$status" = 1 ] && ! grep -q "^gh api -X PUT\|git/commits\|updateRefs" "$root/calls" && grep -q "preserving remote edits to Casks/ksail.rb" "$root/out"'
done

root="$(new_fixture rebuild-foreign-commit "$outdated")"
status=0
run "$root" GH_BEHIND=1 GH_COMMIT_AUTHOR=someone || status=$?
check "an update holding someone else's commit is not rebuilt" '[ "$status" = 0 ] && ! grep -q "git/commits\|updateRefs" "$root/calls" && grep -q "leaving it as it is" "$root/out"'

root="$(new_fixture rebuild-foreign-file "$outdated")"
status=0
run "$root" GH_BEHIND=1 GH_CHANGED_FILE=README.md || status=$?
check "an update changing another file is not rebuilt" '[ "$status" = 0 ] && ! grep -q "git/commits\|updateRefs" "$root/calls"'

root="$(new_fixture rebuild-truncated "$outdated")"
status=0
run "$root" GH_BEHIND=1 GH_TOTAL_COMMITS=251 || status=$?
check "an update with more commits than GitHub lists is not rebuilt" '[ "$status" = 0 ] && ! grep -q "git/trees\|git/commits\|updateRefs" "$root/calls" && grep -q "leaving it as it is" "$root/out"'

root="$(new_fixture rebuild-unsigned "$outdated")"
status=0
run "$root" GH_BEHIND=1 GH_REBUILT= || status=$?
check "a commit GitHub did not sign is never published" '[ "$status" = 1 ] && ! grep -q updateRefs "$root/calls" && grep -q "could not rebuild bump-ksail-2.0.0" "$root/out"'

root="$(new_fixture rebuild-unread "$outdated")"
status=0
run "$root" GH_COMPARE_EXIT=1 || status=$?
check "an unreadable comparison fails the run and moves nothing" '[ "$status" = 1 ] && ! grep -q "git/commits\|updateRefs" "$root/calls"'

root="$(new_fixture rebuild-raced "$outdated")"
status=0
run "$root" GH_BEHIND=1 GH_MOVE_EXIT=1 || status=$?
check "a refused move fails the run" '[ "$status" = 1 ] && grep -q "could not rebuild bump-ksail-2.0.0" "$root/out"'

exit "$fail"
