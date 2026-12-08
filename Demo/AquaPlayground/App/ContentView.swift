import AquaForge
import SwiftUI

/// Demo window: Snow Leopard chrome, drawn with the vector controls, around four tabs: one per control family, a side-by-side comparison,
/// and a magnified Retina comparison.
struct ContentView: View {
	/// The hosting window, driven by the Aqua traffic lights.
	@State private var window: NSWindow?
	/// Shared demo state, so the controls stay in sync across tabs.
	@State private var model = DemoModel()

	var body: some View {
		VStack(spacing: 0) {
			DemoTitlebar(window: window, model: model)
			DemoTabContent(model: model)
		}
		.frame(minWidth: 720, maxWidth: .infinity, minHeight: 640, maxHeight: .infinity, alignment: .top)
		.background(Color(white: 0.93))
		.background(WindowAccessor(window: $window))
		.overlay(alignment: .bottomTrailing) {
			Vector.ResizeGrip().padding(1)
		}
		.ignoresSafeArea()
		.aquaAppearance(model.graphite ? .graphite : .blue)
		.foregroundStyle(.black)
		.preferredColorScheme(.light) // Aqua predates dark mode
	}
}

#Preview {
	ContentView()
}
