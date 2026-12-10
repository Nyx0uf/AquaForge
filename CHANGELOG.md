# Changelog

## 2026.3

The controls' namespace is `Aqua`, and the public API follows SwiftUI's conventions: assertion-style Bool
parameters, `Hashable` selections and internal palettes. Also new: DocC documentation and `.buttonStyle(.aqua)`.

### Changed

- **Breaking:** the controls' namespace is `Aqua` instead of `Vector`, since it is the only family left:
  `Aqua.Checkbox`, `Aqua.Slider`, `Aqua.Window`… `AquaTitlebarBackground`, `WindowAccessor` and `WindowObservingView`
  move into it too, as `Aqua.TitlebarBackground`, `Aqua.WindowAccessor` and `Aqua.WindowObservingView`.
- **Breaking:** Bool parameters read as assertions, like `isOn`: `isMixed`, `isPressed`, `isSelected`,
  `isHovering`, `isInactive` and `isDirty` replace `mixed`, `pressed`, `selected`, `hovering`, `inactive` and
  `dirty`, as in `Checkbox(title:isOn:isMixed:)` and `Window(title:isDirty:content:)`.
- **Breaking:** `RadioGroup` and `SegmentedControl` are generic over a `Hashable` selection, like `Picker`:
  `init(values:selection:title:)`, or `init(selection:title:)` for a `CaseIterable` type. The `options:` and
  `segments:` initializers still bind an index.
- **Breaking:** the palettes and glass rendering (`GlassPalette`, `GlassShadow`, `Glass`, `PushButtonPalette`,
  `SegmentPalette`, `TrafficLightPalette` and their presets) are internal: they are fitted artwork data, not API.
- The demo's own controls are Aqua ones, so screenshots look like Snow Leopard: segmented controls for the
  appearance and the tabs, which straddle the top edge of the content box as 10.6 drew a tab view, and a checkbox
  for Graphite.

### Added

- `Slider(value:in:step:tickMarks:onEditingChanged:)` reports when a drag starts and ends, as SwiftUI's does.
- `SearchField(text:prompt:)` takes a placeholder; "Search" stays the default.
- DocC documentation: a landing page with every public type by topic, "Getting Started", and "Graphite and
  Dark Windows". Build it with Product › Build Documentation in Xcode.
- `.buttonStyle(.aqua)` and `.buttonStyle(.aqua(isDefault: true))` for `Aqua.PushButtonStyle`.

### Removed

- The deprecated `scale:` initializers of `SearchGlass`, `SearchCancel` and `TrafficLightGlyph`; pass `size`.

### Fixed

- `SegmentSeparator` draws nothing at zero height instead of computing an infinite width.
- `WindowAccessor` reports the window to the current binding when it changes, not only to the first one.
- The Window demo's previews are hidden from VoiceOver, which could press their close button and close the demo.

## 2026.2

The package is now `Vector` only, with no Apple artwork: the original bitmaps moved into the demo app, which still
compares both families. Also new: Graphite, Aqua window chrome, tick-mark sliders and a dimmed look in dark windows.

### Added

- `Slider` takes a range and an optional step (`Slider(value:in:step:)`) and snaps to the step while dragging.
- Titles of `Checkbox`, `RadioGroup` and `SegmentedControl` written as string literals are looked up in the
  app's string table, as with SwiftUI's `Text`; `String` values are shown as they are.
- Graphite appearance: `.aquaAppearance(.graphite)`. `Bitmap` uses Snow Leopard's Graphite artwork (38 more PNGs);
  `Vector` draws palettes fitted to that artwork, state by state.
- The package's own strings (search placeholder, VoiceOver labels) come from its `Localizable.xcstrings`.
- The code is available under the MIT License; Apple's artwork is not covered by it.
- `Window(title:dirty:content:)`: an Aqua titlebar with the traffic lights and a centred title above the content.
- `ResizeGrip(showsBackground: false)` draws only the grooves, for a window's own background. `Bitmap` uses
  resize_grip_grooves.png, made from the original by making everything but the grooves transparent.
- The demo has a System / Light / Dark appearance switch.
- Disabled radios: `Bitmap.Radio` uses the original disabled artwork, and the demo shows a disabled group.
- In an inactive window, checked and mixed checkboxes lose their tint: clear glass with a dark mark. `Bitmap` uses the
  cb_clear checked and mixed artwork, which was bundled but unused; `Vector` draws its clear glass under the mark.
  The demo's `Bitmap.Checkbox.assetName` takes `isActive`. Radios keep their tint: there is no clear selected radio artwork.
- In an inactive window a selected segment shows the darker clear glass with dark text, and the slider knob loses its
  colour. There is no artwork for either: the segment uses Apple's clear pressed glass, and the knob is the active
  knob desaturated, since even the pointed knob is blue.

- `Slider(value:in:step:tickMarks:)` draws tick marks above the track, with the pointed knob
  (slider_thumb_south) in place of the round one; `Vector.PointedSliderKnob` is its redraw. The artwork's point
  faces up, so the ticks sit above the track. There is no Graphite pointed knob: `Bitmap` uses one derived from the
  blue artwork, recoloured with the mapping from the blue to the Graphite round knob.

- In a dark appearance the `Vector` controls dim their light artwork, so white glass doesn't glare; disabled
  artwork is dimmed further, so it fades into the window, and the spinner turns light. Aqua had no dark controls:
  this is invented, and `Bitmap` is unchanged. Light windows draw exactly as before.

### Changed

- The demo's own controls are native: segmented controls for the tabs and the appearance, and a switch for
  Graphite, instead of Aqua ones, so the demo's own controls are not mistaken for the controls on show.
- **Breaking:** the package is `Vector` only and contains no Apple artwork. `Bitmap.*` and the original PNGs moved
  into the demo app, which still compares both families; the shared layout it needs is `@_spi(Bitmap)`.

- The `Vector` controls match the original artwork more closely: palettes fitted per state, and per window button.
- Disabled `Vector` checkboxes and radios are drawn as the original's flat translucent grey, fitted row by row;
  the disabled checkbox was too opaque and too light, and the radio had no disabled look.
- The demo window follows the system appearance; the controls keep their light Aqua look (`Vector` dims it, see Added).
- In a dark appearance, `AquaTitlebarBackground` and `Window` draw a dark version of the Aqua titlebar gradient,
  with a light engraved title. Aqua had no dark titlebar: this one is invented, not taken from the artwork.
- The titlebar is taller, the traffic lights sit further from its edge, and the title keeps clear of them.
- `Window` makes the content run under the titlebar itself, so it no longer needs a hidden-titlebar window style.
- `PushButtonStyle(isDefault: true)` makes Return press the button, so `.keyboardShortcut(.defaultAction)` is no
  longer needed. The style is now a `PrimitiveButtonStyle`; `.buttonStyle(...)` call sites are unchanged.
- `Vector.SearchGlass`, `Vector.SearchCancel` and `Vector.TrafficLightGlyph` take `size`, their width in points, like
  the other glyphs. Their initializers taking `scale:` are deprecated.
- The checkbox documentation says that the caller owns `mixed`: a click toggles `isOn` and leaves the dash.
- With Reduce Motion, barber poles stay still and spinners step 3 times a second instead of 12.
- The vector barber pole is throttled to 40 frames a second, like the bitmap one.
- The demo is a single window, built for Apple silicon only.

### Fixed

- A stepped slider could stop one step short of its top value when floating-point error put the last step a hair
  above the range (`0...0.3`, step `0.1`).
- With tick marks, the pointed knob and the ticks snap to the same pixels, so the point stays on its tick.
- In a dark window, `Vector.PushButtonGlyph(isEnabled: false)` dims as a disabled button, and `SearchGlass`,
  `SearchCancel` and `SearchFieldBezel` dim when used on their own.
- The demo's Retina Zoom shows the Graphite originals when Graphite is on, like the vector columns.
- A disabled mixed `Bitmap.Checkbox` showed a checkmark. It now shows a dash, from cb_clear_disabled+mixed.png,
  made from cb_clear_active+mixed.png at half opacity, the rule the original disabled artwork follows.
- `Vector.ProgressBar` no longer hangs when drawn at zero height.
- A closed `Window` is no longer kept alive by its traffic lights.
- The slider knob no longer stays pressed when a drag is cancelled.
- `Bitmap.Spinner` is drawn without interpolation, like the other bitmaps.
- VoiceOver announces `RadioGroup` and `SegmentedControl` as a radio group and a segmented control, with their
  options and selection, instead of a row of plain buttons.
- Disabled segmented controls, sliders and search fields look disabled, following the original disabled artwork:
  untinted artwork at half opacity, with dark text at 35%. A disabled selected segment shows as darker clear glass,
  and the slider knob keeps its tint, since there is no untinted knob artwork.
- The window title greys in an inactive window.

## 2026.1

First release of AquaForge: Snow Leopard (10.6) Aqua controls for SwiftUI.

### Requirements

- macOS 26 or later, Apple silicon.
- Swift 6.4 tools, Swift 6 language mode.

### Controls

Every control comes in two families with the same API, so a call site switches by changing its prefix:

- `Bitmap.*` draws the original 1x Snow Leopard artwork, pixel for pixel.
- `Vector.*` redraws each control with `Canvas`, sharp at any scale, and matched to the bitmaps on screen.

| Control | Bitmap | Vector |
| --- | :---: | :---: |
| Traffic lights (with the unsaved-changes dot) | ✓ | ✓ |
| Push button (pulsing default button) | ✓ | ✓ |
| Checkbox (on, off and mixed) | ✓ | ✓ |
| Radio button and radio group | ✓ | ✓ |
| Slider | ✓ | ✓ |
| Progress bar and barber pole | ✓ | ✓ |
| Spinner | ✓ | ✓ |
| Segmented control | ✓ | ✓ |
| Search field with clear button | ✓ | ✓ |
| Resize grip | ✓ | ✓ |

### Window chrome

- `WindowAccessor` hides the system traffic lights so the Aqua ones can replace them.
- `AquaTitlebarBackground` draws the Snow Leopard unified titlebar and toolbar.

### Demo app

`Demo/AquaPlayground.xcodeproj` shows every control in four tabs: 10.6 Originals, Vectorized, Side by Side,
and Retina Zoom (each redrawn control at 1x and magnified 4x). Its own window chrome uses the vector controls.
The demo is not part of the package.
