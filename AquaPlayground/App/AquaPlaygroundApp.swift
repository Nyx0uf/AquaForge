import SwiftUI

@main
struct AquaPlaygroundApp: App {
	var body: some Scene {
		WindowGroup("Aqua Playground") {
			ContentView()
		}
		.windowStyle(.hiddenTitleBar)
		.defaultSize(width: 620, height: 560)
	}
}
