# AquaForge

Snow Leopard (10.6) Aqua controls for SwiftUI on macOS 26+.

Two families with the same API, so a call site can switch by changing the prefix:

- **`Bitmap.*`**: drawn from the original 1x PNGs, extracted from the Mac OS X 10.6 Snow Leopard install media
  (pixel-exact, soft on Retina). One is derived: resize_grip_grooves.png is resize_grip.png with everything but
  the grooves made transparent.
- **`Vector.*`**: redrawn with `Canvas`, sharp at any scale.

![The AquaPlayground demo showing every control from the 10.6 originals and the vectorized family side by side](docs/side-by-side.png)

## Install

Xcode: *File › Add Package Dependencies…* and enter `https://github.com/Nyx0uf/AquaForge.git`.
In `Package.swift`:

```swift
.package(url: "https://github.com/Nyx0uf/AquaForge.git", from: "2026.1.0"),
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
            Button("OK") {}.buttonStyle(Bitmap.PushButtonStyle(isDefault: true))   // Return presses it
        }
        .preferredColorScheme(.light)               // optional: Aqua had no dark mode
    }
}
```

As with SwiftUI's `Text`, titles written as string literals are looked up in your app's string table, and
`String` values are shown as they are. The package's own strings (the search placeholder and VoiceOver labels)
come from its `Localizable.xcstrings`.

Tick marks: `Bitmap.Slider(value: $rating, in: 0...10, step: 1, tickMarks: 11)` draws evenly spaced ticks above
the track and swaps the round knob for Snow Leopard's pointed one. Ticks don't snap by themselves: pass the `step`
that lands on them.

Graphite: `.aquaAppearance(.graphite)` switches both families to Snow Leopard's Graphite appearance. `Bitmap`
draws the original Graphite artwork; `Vector` draws palettes fitted to that artwork, state by state.

Custom Aqua window chrome: `Vector.Window(title:dirty:content:)` puts an Aqua titlebar with the traffic lights and a
centred title above your content, and hides the system traffic lights. The pieces are public too: `WindowAccessor`,
`AquaTitlebarBackground()`, and `Vector.TrafficLights(window:dirty:)` and `Vector.ResizeGrip()`, which also come in `Bitmap`
versions. `Window` makes the content run under the titlebar itself, so it needs no particular window style.
In a dark appearance the titlebar draws a darker version of its gradient, with a light title. Aqua never had one;
the traffic lights keep their artwork.

Dark windows: the `Vector` controls keep their light Aqua look but dim it, so white glass doesn't glare. Disabled controls
fade further into the window, and the spinner turns light, like checkbox titles. Like the dark titlebar, this is invented.
`Bitmap` controls draw their artwork untouched in any appearance.

## Controls

| Control | Bitmap | Vector |
| --- | :---: | :---: |
| Window (titlebar with traffic lights and title) | ✓ | ✓ |
| Traffic lights | ✓ | ✓ |
| Push button (pulsing default) | ✓ | ✓ |
| Checkbox | ✓ | ✓ |
| Radio button | ✓ | ✓ |
| Slider (round knob, or pointed knob with tick marks) | ✓ | ✓ |
| Progress bar / barber pole | ✓ | ✓ |
| Spinner | ✓ | ✓ |
| Segmented control | ✓ | ✓ |
| Search field | ✓ | ✓ |
| Resize grip | ✓ | ✓ |

## Layout and conventions

```
Package.swift            the package manifest
Sources/AquaForge/
├── Shared/              used by both families: window chrome, titlebar, AquaAppearance, slider and row layout, Color(hex:)
├── Resources/           Localizable.xcstrings (search placeholder, VoiceOver labels)
├── Bitmap/
│   ├── Bitmap.swift     namespace, Bitmap.image(_:) (loads from Bundle.module)
│   ├── Controls/        Bitmap+<Type>.swift, one type per file
│   └── Assets/          PNGs, bundled via `.process`; names must be unique (flat bundle)
└── Vector/
    ├── Vector.swift     namespace
    ├── Vector+Glass*.swift  GlassPalette, GlassShadow, Glass.draw (shared glass rendering)
    ├── Vector+*Palette*.swift  push button, segment and traffic-light palettes fitted to the artwork
    ├── Vector+Graphite.swift   colour matrices that turn blue artwork Graphite
    └── Controls/        Vector+<Type>.swift
Demo/                    AquaPlayground, the demo app (not part of the package)
```

- New control: `extension Bitmap { public struct X … }` / `extension Vector { public struct X … }`,
  with an explicit `public init` (memberwise inits are internal and not visible to apps).
- Vector controls draw in the original pixel design space (e.g. 18×18) and scale by `size / designSize`.
  A glyph with a fixed shape takes `size`, its width in points; the height follows the design.

Release notes are in [CHANGELOG.md](CHANGELOG.md).

## Demo app

`Demo/AquaPlayground.xcodeproj` is a macOS app that depends on the package at the repository root. Xcode
finds that package by its folder name, so keep the clone in a folder named `AquaForge` (the default). Its
window has four tabs: 10.6 Originals and Vectorized (every control in one family), Side by Side (both
families together), and Retina Zoom (each redrawn control at 1x and magnified 4x).

## License

The code is available under the [MIT License](LICENSE). The bitmap artwork in `Sources/AquaForge/Bitmap/Assets`
comes from the original Snow Leopard install media, is Apple's, and is not covered by that license: check its
licensing before shipping the `Bitmap` family in a distributed app.
