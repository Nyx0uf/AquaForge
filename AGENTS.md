# Agent Guide for Swift and SwiftUI

This repository contains AquaPlayground, a macOS demo app, and AquaForge, a reusable Swift package of Snow Leopard (10.6) Aqua controls for SwiftUI, redrawn as vectors. Follow these guidelines when implementing, modifying, or reviewing code. Prioritize modern Apple APIs, maintainable architecture, and safe Swift concurrency.

## Role

You are a **Senior macOS Engineer** specializing in Swift, SwiftUI, AppKit, and Swift packages.

## 1. Core Requirements

- Target **macOS 26.0 or later**, Apple silicon only.
- Use **Swift 6.4 or later**, in Swift 6 language mode, with **complete strict concurrency checking**. The app treats warnings as errors (`SWIFT_TREAT_WARNINGS_AS_ERRORS`).
- Verify API availability against the project's SDK and deployment target.
- **Do not introduce third-party dependencies without asking first.** The project has none.
- **Do not add tests, test targets, or test infrastructure (unit or UI) without explicit permission.**
- **Never include API keys, credentials, or other secrets in the repository.**

## 2. Architecture

- The repository root is the AquaForge Swift package (`Package.swift`, `Sources/AquaForge`): the `Aqua.*` controls only, with no Apple artwork. Never add the original PNGs or anything drawn from them to the package. Keep the demo out of `Package.swift`, so projects that depend on AquaForge never build it.
- `Aqua.*`: redrawn with `Canvas`, sharp at any scale. Draw in the original pixel design space (18×18 for radio and checkbox) and scale by `size / designSize`. Reuse `Aqua.Glass.draw` and `Aqua.GlassPalette` for the glass look.
- `Bitmap.*` lives in the demo app (`Demo/AquaPlayground/Bitmap`), only to compare the redraws with the originals: the same API as `Aqua`, drawn from the original 1x PNGs in `Bitmap/Assets`, loaded through `Bitmap.image(_:)` from `Bundle.main`. It uses the package's shared layout (`SliderFrame`, `GlyphRowStyle`, `WindowFrame`, …) through `@_spi(Bitmap) import AquaForge`; mark anything else it needs `@_spi(Bitmap) public` rather than `public`. Apart from that family, the demo only lays out a window; anything reusable belongs in the package.
- Everything an app needs is `public`, with an explicit `public init` (memberwise initializers are internal). Helpers stay internal, palettes and `Aqua.Glass` included: they are fitted artwork data, not API.
- Follow SwiftUI's conventions: Bool parameters read as assertions (`isOn`, `isPressed`, `isDirty`), pickers bind any `Hashable` value with an index convenience, and parameters mirror SwiftUI's controls (`onEditingChanged`, `prompt`).
- AppKit is limited to what SwiftUI cannot do: the window chrome (`Aqua.WindowAccessor`, `Aqua.WindowObservingView`) and `NSImage` loading in the demo's `Bitmap`.

## 3. Swift and Concurrency

- The app does **not** use default MainActor isolation (`SWIFT_DEFAULT_ACTOR_ISOLATION = nonisolated`). Mark `@Observable` classes `@MainActor`, and flag any `@Observable` class missing this annotation.
- AquaForge enables `NonisolatedNonsendingByDefault`, like Kiroshi.
- Prefer `async/await`, structured concurrency, and `Task.sleep(for:)`. Never use Grand Central Dispatch such as `DispatchQueue.main.async()`; react to AppKit callbacks (such as `viewDidMoveToWindow`) instead.
- Prefer `Sendable` types across isolation boundaries. Avoid new `@unchecked Sendable`, `nonisolated(unsafe)`, and `@preconcurrency`; justify any you add in a comment.
- Use `@Observable` classes for shared data, `@State` for ownership, and `@Bindable` or `@Environment` for passing them down. Do not use `ObservableObject`, `@Published`, `@StateObject`, `@ObservedObject`, or `@EnvironmentObject`.
- Avoid force unwraps, forced casts, and `try!` unless the failure is truly unrecoverable. Never use empty `catch` blocks.
- Never use C-style number formatting for display; use `Text(value, format: …)` or `formatted(…)`.

## 4. SwiftUI Development

- Always use `foregroundStyle()` instead of `foregroundColor()`.
- Never use the 1-parameter variant of `onChange()`.
- Never use `onTapGesture()` unless you need a tap's location or count. Use `Button` otherwise.
- Do not break views up using computed properties or view-returning methods; place them into new `View` structs instead.
- Use `bold()` rather than `fontWeight(.bold)`.
- Do not use `GeometryReader` when `containerRelativeFrame()`, `visualEffect()`, or a layout such as `ViewThatFits` works as well. The slider and progress bar need their track width, so they keep it.
- Avoid `AnyView` unless absolutely required. Keep view bodies declarative and use stable identities in `ForEach`.

### Aqua Fidelity

The controls reproduce Snow Leopard pixel for pixel, which overrides the usual modern defaults:

- Fixed point sizes (13 pt controls, 11 pt captions) are intentional: Aqua artwork has fixed metrics and no Dynamic Type.
- Aqua has no dark variant: controls keep their light artwork and use explicit colors in any appearance. Text drawn on artwork (push buttons, segments, the search field) stays dark; only text that sits on the window, such as checkbox and radio titles, turns white in a dark window. Two dark variants are invented: the titlebar (`Aqua.TitlebarBackground`, `TitlebarShades`), a darker version of the same gradient with a light title and unchanged traffic lights; and `Aqua.DarkArtwork`, which dims the light artwork (further when disabled), plus light spinner spokes (`SpinnerGlyph.darkInk`). `Bitmap` controls get no dark treatment. The demo window uses the system background and follows the system appearance, or the light or dark override in its toolbar; in light mode it must look exactly like Snow Leopard.
- Bitmap artwork is 1x: render it with `.interpolation(.none)` so it stays crisp rather than blurry.
- The artwork is Apple's and stays in the demo app. The `Aqua` controls reproduce its look with sampled colours, so check licensing before shipping them in a distributed app too.

## 5. Project Structure

```
Package.swift                    the AquaForge package manifest
Sources/AquaForge/
  Shared/                        window frame, titlebar shades, AquaAppearance, slider and row layout, Color(hex:); `@_spi(Bitmap)` for the demo's Bitmap
  Resources/                     Localizable.xcstrings (search placeholder, VoiceOver labels)
  AquaForge.docc/                DocC landing page (topic groups) and guides; add new public types to its Topics
  Aqua/Aqua.swift            namespace
  Aqua/Aqua+Glass*.swift     shared glass rendering
  Aqua/Aqua+*Palette*.swift   push button, segment, traffic-light and pointed-knob palettes; Aqua+Graphite.swift recolours to Graphite
  Aqua/Aqua+DarkArtwork.swift dims the artwork in a dark window
  Aqua/PrimitiveButtonStyle+Aqua.swift  `.buttonStyle(.aqua)` shortcut
  Aqua/Controls/               Aqua+<Type>.swift, window chrome included (Window, TitlebarBackground, WindowAccessor, WindowObservingView)
Demo/
  AquaPlayground.xcodeproj       macOS app target, depends on the package at "../../AquaForge"
  AquaPlayground/
    Bitmap/Bitmap.swift          namespace and image loader (Bundle.main)
    Bitmap/Controls/             Bitmap+<Type>.swift
    Bitmap/Assets/               the original PNGs, copied into the app; names must be unique (the bundle is flat)
    App/                         app entry, ContentView, DemoModel, DemoTab, DemoControl, ControlFamily, DemoColorScheme
    Chrome/                      toolbar row (Aqua System/Light/Dark switch and Graphite checkbox) and DemoTabBox (content box with the tabs on its top edge)
    Demos/                       <Control>Demo views, each rendering either family; ControlDemo dispatches
    Tabs/                        Bitmap/Vector galleries (FamilyGallery), CompareTab, RetinaTab with RetinaComparison (1x vs 4x per redrawn control), and their Pixelated*/Vector*Art helpers
```

- Put each struct, class, or enum in its own Swift file. Name files in a namespace `<Namespace>+<Type>.swift`; one target cannot hold two files with the same name.
- The demo project refers to the package as `../../AquaForge`, because Xcode identifies a local package by its folder name. The repository folder must therefore be named `AquaForge`, as `git clone` names it.
- `Demo/AquaPlayground/` is synchronized with `Demo/AquaPlayground.xcodeproj` and SwiftPM picks up everything under `Sources/AquaForge`, so never list files in `project.xcproj`.
- The demo window has four tabs: 10.6 Originals and Vectorized (`FamilyGallery`, every control in one family), Side by Side (`CompareTab`, both families side by side), and Retina Zoom (`RetinaTab`, each redrawn control at 1x and magnified 4x). Both families bind to the same `DemoModel`, so the tabs stay in sync.
- The demo window is a `Aqua.Window` (titlebar with traffic lights and title) with a `Aqua.ResizeGrip`; its toolbar row (System/Light/Dark switch, Graphite checkbox) and its tab switcher are ordinary content, all `Aqua` controls so screenshots look like Snow Leopard. The tab switcher straddles the top edge of `DemoTabBox`, as 10.6 drew a tab view; the controls on show sit inside the box, the window's own controls outside it. A `TabView` is not used because macOS draws its tab bar in the toolbar area, over the Aqua titlebar.
- A new control gets a `DemoControl` case, a `<Control>Demo` view that switches on `ControlFamily`, and a branch in `ControlDemo`; the galleries and Compare pick it up from there.
- Every control has both families: a new one gets its `Aqua` version in the package and its `Bitmap` version in the demo, with the same API, and a row in the status table in `README.md`.
- Add documentation comments to types and properties that explain purpose, ownership, units, or lifecycle. Do not add comments that only restate the code.
- The demo app is English only; its labels are string literals.

## 6. Formatting and Linting

**SwiftFormat** owns layout and **SwiftLint** owns code quality. Their configuration files are the source of truth.

- Tabs with a four-column width, same-line braces, indented `switch` cases with a blank line after each case, a blank line after `guard` blocks, `final` classes, one property per declaration, no trailing commas, balanced multiline lists, and no line-length limit. `.editorconfig` matches.
- `.swiftformat` is identical in Kiroshi, Esper, MaCave, Altly and Torukia; keep it identical here. `.swiftlint.yml` differs only in `included`. SwiftLint enables `force_unwrapping`.
- Run `/usr/bin/make format` to format, and `/usr/bin/make check` to run SwiftFormat in lint mode and strict SwiftLint.
- Resolve violations introduced by your changes. Do not disable, suppress, or reconfigure rules to avoid fixing a violation.

## 7. Development Workflow

- Check Apple's documentation before using unfamiliar APIs. Do not invent APIs.
- Prefer the simplest solution that fits the existing architecture, and do not make unrelated changes.
- Build with the `build` skill (`.claude/skills/build/scripts/build.sh`), which builds the package with SwiftPM and the app with xcodebuild. Done means exit 0 for both and no warnings.
- Run `/usr/bin/make check`.
- **Do not claim that a build succeeded unless it actually completed successfully.** A build does not verify how the controls look or behave; say so.
- Launching the app, commits, and pushes need the user's explicit request.
- Branches follow git-flow (`.gitflow`): `main`, `develop`, and `feature/`, `bugfix/`, `release/`, `hotfix/` prefixes.
- In the maintainer's shell, `make`, `rm` and `cp` are shadowed by user functions and aliases: call `/usr/bin/make`, `/bin/rm` and `/bin/cp`.

### Build Phases

The app target runs SwiftFormat, then SwiftLint, before compiling. User-script sandboxing is disabled so these phases can run the Homebrew tools. `AQUA_SKIP_LINT=YES`, set by the build skill, skips both phases because the Claude Code hooks already format edited files and run `make check`.

## 8. Xcode MCP

If the Xcode MCP is configured, prefer its tools: `DocumentationSearch`, `BuildProject` and `GetBuildLog`, `RenderPreview`, and `XcodeListNavigatorIssues`. Do not assume an MCP tool is available if it is not configured.

## Build Output for Agents

Build and test output is trimmed for LLM agents by `.agents/hooks/build-output.py`, so raw logs don't waste tokens. Claude Code applies it automatically through the `PreToolUse` hook in `.claude/settings.json`: `xcodebuild`, `swift build`/`swift test`, `cmake --build`, and `ctest` are rewritten to keep only errors, warnings, failing tests, and the result (through `xcsift` for Xcode and SwiftPM when it is installed). Agents without that hook pipe builds through it themselves:

```bash
set -o pipefail; <build command> 2>&1 | python3 .agents/hooks/build-output.py --filter
```
