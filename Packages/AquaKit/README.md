# AquaKit

Snow Leopard (10.6) Aqua controls for SwiftUI on macOS 26+.

Two families with the same API, so a call site can switch by changing the prefix:

- **`Bitmap.*`**: drawn from the original 1x PNGs (pixel-exact, soft on Retina).
- **`Vector.*`**: redrawn with `Canvas`, sharp at any scale.

## Install

Xcode: *File › Add Package Dependencies… › Add Local…* and pick this folder
(or a Git URL once it's published). In `Package.swift`:

```swift
.package(path: "../AquaKit"),
// target:
.product(name: "AquaKit", package: "AquaKit"),
```

## Use

```swift
import SwiftUI
import AquaKit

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
`Bitmap.TrafficLights(window:dirty:)`, `AquaTitlebarBackground()`, `Bitmap.ResizeGrip()`.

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
Sources/AquaKit/
├── Shared/              window chrome, Color(hex:), row layout used by both families
├── Bitmap/
│   ├── Bitmap.swift     namespace, Bitmap.image(_:) (loads from Bundle.module)
│   ├── Controls/        Bitmap+<Type>.swift, one type per file
│   └── Assets/          PNGs, bundled via `.process`; names must be unique (flat bundle)
└── Vector/
    ├── Vector.swift     namespace
    ├── Vector+Glass*.swift  GlassPalette, Glass.draw (shared glass rendering)
    └── Controls/        Vector+<Type>.swift
```

- New control: `extension Bitmap { public struct X … }` / `extension Vector { public struct X … }`,
  with an explicit `public init` (memberwise inits are internal and not visible to apps).
- Vector controls draw in the original pixel design space (e.g. 18×18) and scale by `size / designSize`.

The artwork is Apple's; check its licensing before shipping AquaKit in a distributed app.
