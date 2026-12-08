# AquaPlayground

Demo app for **AquaKit**, the reusable Aqua controls package in [`Packages/AquaKit`](Packages/AquaKit/README.md).

```
AquaPlayground.xcodeproj    macOS app target, depends on the local AquaKit package
AquaPlayground/App/         demo window (ContentView) and comparisons (RadioComparison)
Packages/AquaKit/           the Swift package: all controls and their assets
```

All control code lives in the package. The app only lays out a demo window, so anything added
to AquaKit is immediately usable here and in any other project that adds the package.

## Tooling

Same setup as MaCave, Kiroshi, Altly and Esper: SwiftFormat and SwiftLint (shared configs, also run as build
phases), `make format` / `make check`, git-flow branches, and Claude Code hooks and a `build` skill
(see [AGENTS.md](AGENTS.md)).

```bash
/usr/bin/make check
```

```bash
.claude/skills/build/scripts/build.sh
```
