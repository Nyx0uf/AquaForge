---
name: build
description: Build the AquaForge package with SwiftPM and the AquaPlayground macOS app with xcodebuild, and report compiler errors and warnings. Use after changing Swift code, assets or the package manifest, before committing, or whenever asked to build or compile. Does not run the app.
---

# Build AquaPlayground

Run the build script from the repository root (it takes a minute or two, so run it in the background if the turn has other work):

```bash
.claude/skills/build/scripts/build.sh
```

It runs `swift build` on the AquaForge package at the repository root, then builds the `AquaPlayground` scheme of `Demo/AquaPlayground.xcodeproj` for `generic/platform=macOS`, unsigned, and prints for each target its exit status followed by the unique `error:` / `warning:` lines. Pass `swift` or `app` to build only one.

## Why these flags

- `ARCHS=arm64`: Apple silicon only.
- `CODE_SIGNING_ALLOWED=NO`: no signing identity is needed to compile.
- `AQUA_SKIP_LINT=YES`: the SwiftFormat and SwiftLint build phases exit early, because the project hooks already format edited files and run `make check`. Builds from Xcode still run both phases.
- SwiftPM's scratch path and Xcode's DerivedData go to `$BUILD_DIR` (default `$TMPDIR/aquaplayground-build`), so they never touch `.build/` or the user's Xcode DerivedData. Set `BUILD_DIR` to a scratchpad folder if one is available.

## Reading the result

- Done means **exit=0 for both targets and no warnings**. The app builds warning-free under Swift 6.4 strict concurrency with warnings as errors, so treat any new warning as a failure to fix.
- If a line points at a file you did not touch, check the full log (path printed per target) before assuming it is pre-existing. Say whether each problem is in AquaForge or in the app.
- New files join their targets automatically: `Demo/AquaPlayground/` is a synchronized folder and SwiftPM picks up everything under `Sources/AquaForge`.

## After building

Also run `/usr/bin/make check` (SwiftFormat lint + SwiftLint strict). Use `/usr/bin/make`, not `make`, which fails in zsh here.
