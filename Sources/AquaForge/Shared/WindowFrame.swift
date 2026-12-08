import AppKit
import SwiftUI

/// Layout shared by the `Window` of both families: an Aqua titlebar holding the traffic lights and a centred title,
/// above the window's content.
struct WindowFrame<Lights: View, Content: View>: View {
	let title: Text
	/// Builds the family's traffic lights for the hosting window, `nil` until the view is installed in one.
	let lights: (NSWindow?) -> Lights
	let content: Content
	/// The hosting window, reported by `WindowAccessor`; the traffic lights close, minimize and zoom it.
	@State private var window: NSWindow?

	var body: some View {
		VStack(spacing: 0) {
			ZStack {
				title
					.font(.system(size: 13))
					.lineLimit(1)
					.foregroundStyle(Color(white: 0.2))
					.shadow(color: .white.opacity(0.8), radius: 0, y: 1)
					.padding(.horizontal, 70)
				HStack {
					lights(window)
					Spacer()
				}
				.padding(.horizontal, 8)
			}
			.frame(maxWidth: .infinity)
			.frame(height: 22)
			.background(AquaTitlebarBackground())
			// The Aqua titlebar is light in any appearance.
			.environment(\.colorScheme, .light)
			content
		}
		.background(WindowAccessor(window: $window))
	}
}
