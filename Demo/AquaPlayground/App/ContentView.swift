import AppKit
import AquaForge
import SwiftUI

/// Demo window: an Aqua window drawn with the vector controls, with a toolbar row above four tabs: one per control family, a side-by-side comparison,
/// and a magnified Retina comparison.
struct ContentView: View {
	/// Shared demo state, so the controls stay in sync across tabs.
	@State private var model = DemoModel()
	@Environment(\.colorScheme) private var colorScheme

	var body: some View {
		Vector.Window(title: "Aqua Playground", dirty: model.dirty) {
			DemoToolbar(model: model)
			DemoTabContent(model: model)
		}
		.frame(minWidth: 800, maxWidth: .infinity, minHeight: 640, maxHeight: .infinity, alignment: .top)
		.overlay(alignment: .bottomTrailing) {
			Vector.ResizeGrip(showsBackground: false).padding(1)
		}
		.ignoresSafeArea()
		.aquaAppearance(model.graphite ? .graphite : .blue)
		.foregroundStyle(colorScheme == .dark ? Color.white : Color.black)
		// Set on the app rather than with preferredColorScheme, which does not reliably return to the system's.
		.onChange(of: model.colorScheme, initial: true) { _, scheme in
			NSApp.appearance = scheme.appearance
		}
	}
}
