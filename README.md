# AquaForge

Snow Leopard (10.6) Aqua controls for SwiftUI on macOS 26+.

The package is **`Aqua.*`**: every control redrawn with `Canvas`, sharp at any scale, with no Apple artwork in it.

The original 1x PNGs, extracted from the Mac OS X 10.6 Snow Leopard install media, live only in the demo app, which
draws them as a **`Bitmap.*`** family with the same API, to compare against the redraws. A few are derived:
resize_grip_grooves.png is resize_grip.png with everything but the grooves made transparent,
cb_clear_disabled+mixed.png is cb_clear_active+mixed.png at half opacity, and the two Graphite pointed slider knobs
are recoloured from the blue ones.

![The AquaPlayground demo showing every control from the 10.6 originals and the vectorized family side by side](docs/side-by-side.png)

## Install

Xcode: *File › Add Package Dependencies…* and enter `https://github.com/Nyx0uf/AquaForge.git`.
In `Package.swift`:

```swift
.package(url: "https://github.com/Nyx0uf/AquaForge.git", from: "2026.2.0"),
// target:
.product(name: "AquaForge", package: "AquaForge"),
```

Only `Sources/AquaForge` is built into your app; the demo app in `Demo/`, and the original artwork in it, is not
part of the package.

## Use

```swift
import SwiftUI
import AquaForge

enum Size: CaseIterable { case small, large }

struct Prefs: View {
    @State private var size = Size.small
    @State private var shuffle = true
    @State private var volume = 0.5

    var body: some View {
        VStack(alignment: .leading) {
            Aqua.Checkbox(title: "Shuffle", isOn: $shuffle)
            Aqua.RadioGroup(selection: $size) { Text($0 == .small ? "Small" : "Large") }
            Aqua.Slider(value: $volume)
                .accessibilityLabel("Volume")
            Aqua.ProgressBar(value: nil)          // barber pole
            Button("OK") {}.buttonStyle(.aqua(isDefault: true))   // Return presses it
        }
        .preferredColorScheme(.light)               // optional: Aqua had no dark mode
    }
}
```

`RadioGroup` and `SegmentedControl` bind any `Hashable` value, like `Picker`: pass `values:` and a `title`
closure, or nothing but the `title` for a `CaseIterable` type. `options:` and `segments:` bind an index instead.
Controls with no visible title (`Slider`, `ProgressBar`, `SegmentedControl`) take `.accessibilityLabel(_:)` so
VoiceOver can name them.

As with SwiftUI's `Text`, titles written as string literals are looked up in your app's string table, and
`String` values are shown as they are. The package's own strings (the search placeholder and VoiceOver labels)
come from its `Localizable.xcstrings`.

Tick marks: `Aqua.Slider(value: $rating, in: 0...10, step: 1, tickMarks: 11)` draws evenly spaced ticks above
the track and swaps the round knob for Snow Leopard's pointed one. Ticks don't snap by themselves: pass the `step`
that lands on them.

Graphite: `.aquaAppearance(.graphite)` switches the controls to Snow Leopard's Graphite appearance, with palettes
fitted to the original Graphite artwork, state by state.

Custom Aqua window chrome: `Aqua.Window(title:isDirty:content:)` puts an Aqua titlebar with the traffic lights and a
centred title above your content, and hides the system traffic lights. The pieces are public too: `Aqua.WindowAccessor`,
`Aqua.TitlebarBackground()`, `Aqua.TrafficLights(window:isDirty:)` and `Aqua.ResizeGrip()`. `Aqua.Window` makes the
content run under the titlebar itself, so it needs no particular window style.
In a dark appearance the titlebar draws a darker version of its gradient, with a light title. Aqua never had one;
the traffic lights keep their artwork.

Dark windows: the controls keep their light Aqua look but dim it, so white glass doesn't glare. Disabled controls
fade further into the window, and the spinner turns light, like checkbox titles. Like the dark titlebar, this is invented.
The demo's `Bitmap` controls draw their artwork untouched in any appearance.

## Controls

| Control | Aqua (package) | Bitmap (demo only) |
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
├── Shared/              window frame and titlebar shades, AquaAppearance, slider and row layout, Color(hex:); the layout the
│                        demo's Bitmap family shares is exposed to it as `@_spi(Bitmap)`
├── Resources/           Localizable.xcstrings (search placeholder, VoiceOver labels)
└── Aqua/
    ├── Aqua.swift     namespace
    ├── Aqua+Glass*.swift  GlassPalette(s), GlassShadow, Glass.draw (shared glass rendering)
    ├── Aqua+*Palette*.swift  push button, segment, traffic-light and pointed-knob palettes fitted to the artwork
    ├── Aqua+DarkArtwork.swift  dims the artwork in a dark window
    ├── Aqua+Graphite.swift   colour matrices that turn blue artwork Graphite
    └── Controls/        Aqua+<Type>.swift, the window chrome (Window, TitlebarBackground, WindowAccessor) included
Demo/                    AquaPlayground, the demo app (not part of the package)
└── AquaPlayground/Bitmap/
    ├── Bitmap.swift     namespace, Bitmap.image(_:) (loads from Bundle.main)
    ├── Controls/        Bitmap+<Type>.swift, one type per file
    └── Assets/          the original PNGs, copied into the app; names must be unique (flat bundle)
```

- New control: `extension Aqua { public struct X … }`, with an explicit `public init` (memberwise inits are
  internal and not visible to apps), and its `Bitmap` counterpart in the demo for comparison.
- Controls draw in the original pixel design space (e.g. 18×18) and scale by `size / designSize`.
  A glyph with a fixed shape takes `size`, its width in points; the height follows the design.

The API reference and guides are a DocC catalog in `Sources/AquaForge/AquaForge.docc`: open the package in Xcode
and choose Product › Build Documentation, or run `xcodebuild docbuild -scheme AquaForge -destination 'platform=macOS'`.

Release notes are in [CHANGELOG.md](CHANGELOG.md).

## Demo app

`Demo/AquaPlayground.xcodeproj` is a macOS app that depends on the package at the repository root. Xcode
finds that package by its folder name, so keep the clone in a folder named `AquaForge` (the default). Its
window has four tabs: 10.6 Originals and Vectorized (every control in one family), Side by Side (both
families together), and Retina Zoom (each redrawn control at 1x and magnified 4x).

## License

The code is available under the [MIT License](LICENSE). The package contains no Apple artwork. The bitmap artwork in
`Demo/AquaPlayground/Bitmap/Assets` comes from the original Snow Leopard install media, is Apple's, and is not
covered by that license; it is only used by the demo app, to compare the redraws with the originals. The `Aqua`
controls reproduce Aqua's look, with colours sampled from that artwork: check what that means for you before
shipping them in a distributed app.
