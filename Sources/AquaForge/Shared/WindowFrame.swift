import AppKit
import SwiftUI

/// Layout shared by the `Window` of both families: an Aqua titlebar holding the traffic lights and a centred title,
/// above the window's content.
@_spi(Bitmap) public struct WindowFrame<Lights: View, Content: View>: View {
	let title: Text
	/// Builds the family's traffic lights for the hosting window, `nil` until the view is installed in one.
	let lights: (NSWindow?) -> Lights
	let content: Content
	/// The hosting window, reported by `Aqua.WindowAccessor` and held weakly; the traffic lights close, minimize and zoom it.
	@State private var host = WeakWindow()
	@Environment(\.colorScheme) private var colorScheme
	@Environment(\.controlActiveState) private var activeState

	@_spi(Bitmap) public init(title: Text, lights: @escaping (NSWindow?) -> Lights, content: Content) {
		self.title = title
		self.lights = lights
		self.content = content
	}

	@_spi(Bitmap) public var body: some View {
		VStack(spacing: 0) {
			ZStack {
				// Engraved title: a light shadow below dark text, or a dark shadow above light text.
				title
					.font(.system(size: 13))
					.lineLimit(1)
					.foregroundStyle(Color(white: TitlebarShades.title(active: activeState != .inactive, dark: colorScheme == .dark)))
					.shadow(
						color: colorScheme == .dark ? .black.opacity(0.6) : .white.opacity(0.8),
						radius: 0,
						y: colorScheme == .dark ? -1 : 1
					)
					.padding(.horizontal, 80)
				HStack {
					lights(host.window)
					Spacer()
				}
				.padding(.horizontal, 16)
				// The traffic lights are Aqua artwork, light in any appearance.
				.environment(\.colorScheme, .light)
			}
			.frame(maxWidth: .infinity)
			.frame(height: 28)
			.background(Aqua.TitlebarBackground())
			content
		}
		.background(Aqua.WindowAccessor(window: $host.window))
	}
}
