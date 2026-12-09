import SwiftUI

@main
struct AquaPlaygroundApp: App {
	var body: some Scene {
		// A single window: its model sets the app-wide appearance, which a second window's model would override.
		Window("Aqua Playground", id: "main") {
			ContentView()
		}
		.windowStyle(.hiddenTitleBar)
		.defaultSize(width: 620, height: 560)
	}
}
