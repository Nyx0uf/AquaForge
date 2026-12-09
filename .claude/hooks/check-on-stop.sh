#!/bin/bash
# Stop: run `make check` (SwiftFormat lint + SwiftLint strict) when Swift files have uncommitted changes.
# On failure, exit 2 so Claude sees the problems and fixes them before ending its turn.
set -u
root="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/../.." && pwd)}"
input=$(cat)
# Already continuing because of this hook: don't loop.
[[ "$(jq -r '.stop_hook_active // false' <<<"$input")" == "true" ]] && exit 0
cd "$root" || exit 0
git status --porcelain -- '*.swift' | grep -q . || exit 0
if ! output=$(/usr/bin/make check 2>&1); then
	echo "make check failed. Fix these issues:" >&2
	issues=$(grep -iE 'warning|error|not found|no such file' <<<"$output" | head -40)
	# A tool failure (say swiftlint missing from PATH) matches neither word: show the end of the output instead.
	if [[ -n "$issues" ]]; then
		echo "$issues" >&2
	else
		tail -20 <<<"$output" >&2
	fi
	exit 2
fi
exit 0
