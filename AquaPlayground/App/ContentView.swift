import AquaKit
import SwiftUI

/// Demo window mixing both control families inside custom Snow Leopard window chrome.
struct ContentView: View {
	/// The hosting window, driven by the Aqua traffic lights.
	@State private var window: NSWindow?
	/// Shared demo state, so the controls can interact with each other.
	@State private var model = DemoModel()

	var body: some View {
		VStack(spacing: 0) {
			DemoTitlebar(window: window, model: model)
			DemoContent(model: model)
		}
		.frame(minWidth: 620, maxWidth: .infinity, minHeight: 700, maxHeight: .infinity, alignment: .top)
		.background(Color(white: 0.93))
		.background(WindowAccessor(window: $window))
		.ignoresSafeArea()
		.foregroundStyle(.black)
		.preferredColorScheme(.light) // Aqua predates dark mode
	}
}

#Preview {
	ContentView()
}
