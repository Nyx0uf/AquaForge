#!/bin/bash
# PostToolUse (Edit|Write): format the edited Swift file with the project's SwiftFormat config.
# Only Package.swift and files under Sources/ and Demo/AquaPlayground/ are formatted, matching `make format`.
set -u
root="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/../.." && pwd)}"
file=$(jq -r '.tool_input.file_path // .tool_response.filePath // empty')
[[ "$file" == *.swift ]] || exit 0
case "$file" in
	"$root"/Package.swift | "$root"/Sources/* | "$root"/Demo/AquaPlayground/*) ;;
	*) exit 0 ;;
esac
[[ -f "$file" ]] || exit 0
swiftformat "$file" --config "$root/.swiftformat" --cache ignore --quiet
