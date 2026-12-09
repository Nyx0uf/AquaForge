# Graphite and Dark Windows

Switch the controls to Graphite, and see how they adapt to a dark window.

## Overview

### Graphite

Snow Leopard had two colour variants, Blue and Graphite. Apply ``SwiftUICore/View/aquaAppearance(_:)`` to any
view and every Aqua control inside it follows:

```swift
ContentView()
    .aquaAppearance(.graphite)
```

The coloured glass (default buttons, checked boxes, selected segments, slider knobs, progress, window buttons)
turns the cool grey of the original Graphite artwork, state by state.

### Inactive windows

In an inactive window the controls lose their tint as Snow Leopard's did: checked boxes, selected segments and
the slider knob turn clear or grey, the default button stops pulsing, and the traffic lights grey out. This
follows SwiftUI's `controlActiveState`, so it needs no code.

### Dark windows

Aqua had no dark mode. In a dark appearance the controls keep their light artwork but dim it, so white glass
doesn't glare; disabled controls dim further, so they fade into the window. Text drawn on the artwork (push
buttons, segments, the search field) stays dark, while titles that sit on the window, such as checkbox and radio
titles, turn light. The spinner turns light too, and ``Aqua/Window`` draws a darker version of the titlebar
gradient with a light title.

None of this is original artwork. For the exact Snow Leopard look, keep the window light:

```swift
ContentView()
    .preferredColorScheme(.light)
```
