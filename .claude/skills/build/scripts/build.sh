#!/bin/bash
# Build AquaKit with SwiftPM, then the AquaPlayground macOS app with xcodebuild, unsigned.
# Usage: build.sh [swift] [app]   (default: both)
# Prints per-target exit status and the unique compiler errors/warnings.
# The full log of each target is in $BUILD_DIR/build-<target>.log.
set -u
root="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/../../../.." && pwd)}"
BUILD_DIR="${BUILD_DIR:-${TMPDIR:-/tmp}/aquaplayground-build}"
mkdir -p "$BUILD_DIR"
cd "$root" || exit 1

targets=("$@")
[[ ${#targets[@]} -eq 0 ]] && targets=(swift app)

status=0
for target in "${targets[@]}"; do
	log="$BUILD_DIR/build-$target.log"
	case "$target" in
		swift)
			swift build --package-path Packages/AquaKit --scratch-path "$BUILD_DIR/swiftpm" >"$log" 2>&1
			;;
		app)
			# ARCHS=arm64: Apple silicon only, like the other projects.
			# AQUA_SKIP_LINT=YES: skip the SwiftFormat/SwiftLint build phases; the hooks and make check cover them.
			xcodebuild -project AquaPlayground.xcodeproj -scheme AquaPlayground \
				-destination 'generic/platform=macOS' \
				-derivedDataPath "$BUILD_DIR/DerivedData" \
				ARCHS=arm64 ONLY_ACTIVE_ARCH=YES CODE_SIGNING_ALLOWED=NO AQUA_SKIP_LINT=YES \
				build >"$log" 2>&1
			;;
		*)
			echo "unknown target: $target (expected swift or app)"
			status=2
			continue
			;;
	esac
	code=$?
	echo "$target exit=$code (log: $log)"
	grep -E '^/.*(error|warning):' "$log" | grep -v 'ld: warning' | sort -u
	[[ $code -ne 0 ]] && status=$code
done
exit $status
