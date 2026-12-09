# Getting Started

Add AquaForge to an app and use the Aqua controls in place of SwiftUI's.

## Overview

AquaForge needs macOS 26 or later on Apple silicon, and Swift 6.4 tools. Add the package to your project, then
`import AquaForge` next to SwiftUI.

### Use a control

Each control mirrors the SwiftUI control it replaces, under the ``Aqua`` namespace:

| SwiftUI | AquaForge |
| --- | --- |
| `Toggle` (checkbox style) | ``Aqua/Checkbox`` |
| `Picker` (radio group style) | ``Aqua/RadioGroup`` |
| `Picker` (segmented style) | ``Aqua/SegmentedControl`` |
| `Slider` | ``Aqua/Slider`` |
| `ProgressView(value:)` | ``Aqua/ProgressBar`` |
| `ProgressView()` | ``Aqua/Spinner`` |
| `TextField` in a search field | ``Aqua/SearchField`` |
| `.buttonStyle(.bordered)` | `.buttonStyle(.aqua)` |

Titles written as string literals are looked up in your app's string table, as with `Text`; `String` values are
shown as they are.

### Bind a choice

``Aqua/RadioGroup`` and ``Aqua/SegmentedControl`` bind any `Hashable` value, as `Picker` does. A
`CaseIterable` enum needs only a title for each case:

```swift
enum Sort: CaseIterable { case name, date, size }

@State private var sort = Sort.name

Aqua.SegmentedControl(selection: $sort) { sort in
    switch sort {
        case .name: Text("Name")
        case .date: Text("Date")
        case .size: Text("Size")
    }
}
```

Pass `values:` to offer a subset or another order. For a plain list of titles, `options:` and `segments:` bind
the index of the chosen one.

### Show mixed state

A ``Aqua/Checkbox`` with `isMixed: true` shows a dash. You own it: a click toggles `isOn` and leaves the dash
until you clear `isMixed`, typically by watching `isOn` with `onChange(of:)` and setting every item in the set.

### Snap a slider to ticks

`tickMarks` draws evenly spaced ticks above the track and swaps the round knob for the pointed one. The ticks don't
snap by themselves; pass the `step` that lands on them, the range divided by `tickMarks - 1`:

```swift
Aqua.Slider(value: $rating, in: 0...10, step: 1, tickMarks: 11) { editing in
    if !editing { save() }
}
```

### Make a default button

`.buttonStyle(.aqua(isDefault: true))` draws the pulsing blue default button and makes Return press it, so the
button needs no `.keyboardShortcut(.defaultAction)`.

### Name controls for VoiceOver

Controls with a title announce it. ``Aqua/Slider``, ``Aqua/ProgressBar``, ``Aqua/Spinner`` and
``Aqua/SegmentedControl`` have no visible title, so give them one with `.accessibilityLabel(_:)`.

### Draw an Aqua window

``Aqua/Window`` puts the Aqua titlebar, with the traffic lights and a centred title, above your content, and
hides the system traffic lights. The content runs under the titlebar itself, so the window needs no particular
style. Add ``Aqua/ResizeGrip`` in the bottom-right corner for the full look:

```swift
WindowGroup {
    Aqua.Window(title: "Untitled", isDirty: document.hasChanges) {
        ContentView()
            .overlay(alignment: .bottomTrailing) {
                Aqua.ResizeGrip(showsBackground: false)
            }
    }
}
```

To build your own chrome, combine ``Aqua/TitlebarBackground``, ``Aqua/TrafficLights`` and
``Aqua/WindowAccessor``, which hands you the hosting `NSWindow`.
