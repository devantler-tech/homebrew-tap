#!/usr/bin/env bash
# A merge wakes a waiting update. A lone merge cannot start the next release.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT
cat >"$scratch/gh" <<'STUB'
#!/usr/bin/env bash
set -euo pipefail
case "$*" in
"api --paginate repos/o/r/pulls?state=open&base=main&per_page=100") printf '%s\n' "$PRS" ;;
"api --paginate repos/o/r/pulls/42/commits?per_page=100") printf '%s\n' "$COMMITS" ;;
"api repos/o/r/compare/main...$SHA --jq .behind_by") printf '%s\n' "$BEHIND" ;;
*) echo "Unexpected request: $*" >&2; exit 1 ;;
esac
[ "${UNREADABLE:-}" != yes ]
STUB
chmod +x "$scratch/gh"
export PATH="$scratch:$PATH"
export SHA=3333333333333333333333333333333333333333
bot='{"login":"botantler-2[bot]","id":296234498,"type":"Bot"}'
pr="$(jq -nc --argjson bot "$bot" --arg sha "$SHA" '
  [{number:42,user:$bot,base:{ref:"main"},state:"open",draft:false,auto_merge:{merge_method:"squash"},
    head:{repo:{full_name:"o/r"},ref:"bump-ksail-2.0.0",sha:$sha}}]')"
commits="$(jq -nc --argjson bot "$bot" --arg sha "$SHA" '
  [{sha:$sha,author:$bot,commit:{verification:{verified:true}}}]')"
export PRS="$pr" COMMITS="$commits" BEHIND=1

check() {
	local expected=$1 name=$2 event=${3:-push} result
	if ! result="$(bash "$here/../scripts/cask-update-needed.sh" o/r "$event" 2>"$scratch/stderr")"; then
		result=error
	fi
	if [ "$result" != "$expected" ]; then
		cat "$scratch/stderr" >&2
		echo "FAIL $name: expected $expected, got $result" >&2
		exit 1
	fi
	echo "ok $name"
}

UNREADABLE=yes check true "hourly discovery needs no pull request" schedule
UNREADABLE=yes check true "manual discovery needs no pull request" workflow_dispatch
PRS='[]' check false "single merge"
check true "waiting KSail pair"
PRS=$'[]\n'"$pr" check true "waiting update on page two"
PRS="$(jq '.[0].head.ref="bump-world-at-ruin-0.1.0"' <<<"$pr")" check true "waiting independent Cask"
PRS="$(jq '.[0].head.ref="bump-ksail-pair-2.0.0"' <<<"$pr")" check true "waiting pair recovery"
COMMITS="$(jq 'map(.sha="earlier" | .author.login="botantler-1[bot]" | .author.id=185060876) + .' <<<"$commits")" \
	check true "both Apps signed a refreshed update"
BEHIND=0 check false "already current"
for change in '.draft=true' '.state="closed"' '.auto_merge=null' '.base.ref="next"' \
	'.head.repo.full_name="fork/r"' '.head.ref="kagent/bump-ksail-2.0.0"' '.head.ref="bump-ksail-next"' \
	'.user.login="botantler-2"' '.user.id=42' '.user.type="User"' '.number="42/other"' '.head.sha="bad"'; do
	PRS="$(jq ".[0] |= ($change)" <<<"$pr")" check false "$change"
done
COMMITS="$(jq '.[0].commit.verification.verified=false' <<<"$commits")" check false "unsigned commit"
COMMITS="$(jq '.[0].sha="different"' <<<"$commits")" check false "head changed"
COMMITS="$(jq 'map(.author.login="other") + .' <<<"$commits")" check false "adapted branch"
COMMITS='[]' check false "no signed commits"
UNREADABLE=yes check error "partial API response"
PRS='' check error "empty API response"
BEHIND=null check error "unknown distance from main"
