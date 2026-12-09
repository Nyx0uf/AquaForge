# ``AquaForge``

Snow Leopard's Aqua controls for SwiftUI, redrawn as vectors so they stay sharp at any scale.

## Overview

AquaForge redraws the Mac OS X 10.6 controls with `Canvas`: push buttons, checkboxes, radio buttons, sliders,
progress bars, spinners, segmented controls, the search field and the window chrome. Each one is drawn in the
original pixel design space and scaled, with colours sampled from the original artwork, so at 1x it matches Snow
Leopard and on a Retina display it stays crisp.

The controls live in the ``Aqua`` namespace and follow SwiftUI's own: they bind state, respect `.disabled(_:)`,
lose their tint in an inactive window, and present themselves to VoiceOver as the matching standard control.

```swift
import AquaForge
import SwiftUI

struct Prefs: View {
    @State private var shuffle = true
    @State private var volume = 0.5

    var body: some View {
        VStack(alignment: .leading) {
            Aqua.Checkbox(title: "Shuffle", isOn: $shuffle)
            Aqua.Slider(value: $volume)
            Button("OK") {}
                .buttonStyle(.aqua(isDefault: true))
        }
    }
}
```

The package contains no Apple artwork. The colours are sampled from it, so check the licensing before you ship
the controls in a distributed app.

## Topics

### Essentials

- <doc:GettingStarted>
- <doc:Appearances>

### Buttons

- ``Aqua/PushButtonStyle``
- ``SwiftUI/PrimitiveButtonStyle/aqua``
- ``SwiftUI/PrimitiveButtonStyle/aqua(isDefault:)``

### Choices

- ``Aqua/Checkbox``
- ``Aqua/RadioGroup``
- ``Aqua/SegmentedControl``

### Values and progress

- ``Aqua/Slider``
- ``Aqua/ProgressBar``
- ``Aqua/Spinner``

### Text input

- ``Aqua/SearchField``

### Window chrome

- ``Aqua/Window``
- ``Aqua/TrafficLights``
- ``Aqua/TitlebarBackground``
- ``Aqua/ResizeGrip``
- ``Aqua/WindowAccessor``
- ``Aqua/WindowObservingView``

### Appearance

- ``AquaAppearance``
- ``SwiftUICore/View/aquaAppearance(_:)``
- ``SwiftUICore/EnvironmentValues/aquaAppearance``

### Glyphs

The artwork alone, without behaviour, for custom controls and previews. Each draws one state that you pass in.

- ``Aqua/CheckboxGlyph``
- ``Aqua/Radio``
- ``Aqua/PushButtonGlyph``
- ``Aqua/SegmentGlyph``
- ``Aqua/SegmentSeparator``
- ``Aqua/SegmentPosition``
- ``Aqua/SliderTrack``
- ``Aqua/SliderKnob``
- ``Aqua/PointedSliderKnob``
- ``Aqua/ProgressTrack``
- ``Aqua/SpinnerGlyph``
- ``Aqua/SearchFieldBezel``
- ``Aqua/SearchGlass``
- ``Aqua/SearchCancel``
- ``Aqua/TrafficLightGlyph``
- ``Aqua/TrafficLightKind``
