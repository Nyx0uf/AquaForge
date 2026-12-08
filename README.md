# AquaForge

Snow Leopard (10.6) Aqua controls for SwiftUI on macOS 26+.

Two families with the same API, so a call site can switch by changing the prefix:

- **`Bitmap.*`**: drawn from the original 1x PNGs (pixel-exact, soft on Retina).
- **`Vector.*`**: redrawn with `Canvas`, sharp at any scale.

## Install

Xcode: *File › Add Package Dependencies…* and enter `https://github.com/Nyx0uf/AquaForge.git`.
In `Package.swift`, pin a release tag (or `branch: "main"` before the first one):

```swift
.package(url: "https://github.com/Nyx0uf/AquaForge.git", from: "<version>"),
// target:
.product(name: "AquaForge", package: "AquaForge"),
```

Only `Sources/AquaForge` is built into your app; the demo app in `Demo/` is not part of the package.

## Use

```swift
import SwiftUI
import AquaForge

struct Prefs: View {
    @State private var size = 0
    @State private var shuffle = true
    @State private var volume = 0.5

    var body: some View {
        VStack(alignment: .leading) {
            Bitmap.Checkbox(title: "Shuffle", isOn: $shuffle)
            Vector.RadioGroup(options: ["Small", "Large"], selection: $size)
            Bitmap.Slider(value: $volume)
            Bitmap.ProgressBar(value: nil)          // barber pole
            Button("OK") {}.buttonStyle(Bitmap.PushButtonStyle(isDefault: true))
        }
        .preferredColorScheme(.light)               // Aqua has no dark variant
    }
}
```

Custom Aqua window chrome: `WindowAccessor` (hides the system traffic lights),
`Vector.TrafficLights(window:dirty:)`, `AquaTitlebarBackground()`, `Vector.ResizeGrip()`
(or their `Bitmap` versions).

## Controls

| Control | Bitmap | Vector |
| --- | :---: | :---: |
| Traffic lights | ✓ | ✓ |
| Push button (pulsing default) | ✓ | ✓ |
| Checkbox | ✓ | ✓ |
| Radio button | ✓ | ✓ |
| Slider | ✓ | ✓ |
| Progress bar / barber pole | ✓ | ✓ |
| Spinner | ✓ | ✓ |
| Segmented control | ✓ | ✓ |
| Search field | ✓ | ✓ |
| Resize grip | ✓ | ✓ |

## Layout and conventions

```
Package.swift            the package manifest
Sources/AquaForge/
├── Shared/              window chrome, Color(hex:), row layout used by both families
├── Bitmap/
│   ├── Bitmap.swift     namespace, Bitmap.image(_:) (loads from Bundle.module)
│   ├── Controls/        Bitmap+<Type>.swift, one type per file
│   └── Assets/          PNGs, bundled via `.process`; names must be unique (flat bundle)
└── Vector/
    ├── Vector.swift     namespace
    ├── Vector+Glass*.swift  GlassPalette, Glass.draw (shared glass rendering)
    └── Controls/        Vector+<Type>.swift
Demo/                    AquaPlayground, the demo app (not part of the package)
```

- New control: `extension Bitmap { public struct X … }` / `extension Vector { public struct X … }`,
  with an explicit `public init` (memberwise inits are internal and not visible to apps).
- Vector controls draw in the original pixel design space (e.g. 18×18) and scale by `size / designSize`.

The artwork is Apple's; check its licensing before shipping AquaForge in a distributed app.

## Demo app

`Demo/AquaPlayground.xcodeproj` is a macOS app that depends on the package at the repository root. Xcode
finds that package by its folder name, so keep the clone in a folder named `AquaForge` (the default). Its
window has four tabs: 10.6 Originals and Vectorized (every control in one family), Side by Side (both
families together), and Retina Zoom (each redrawn control at 1x and magnified 4x).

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
