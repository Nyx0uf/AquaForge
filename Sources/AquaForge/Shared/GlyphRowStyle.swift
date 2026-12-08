import SwiftUI

/// Layout shared by checkbox and radio rows of both families: glyph + 13pt label.
///
/// The label sits on the window rather than on Aqua artwork, so it is black as in Snow Leopard, and white when
/// the app shows the controls in a dark window.
struct GlyphRowStyle<Glyph: View>: ButtonStyle {
	let glyph: (_ pressed: Bool) -> Glyph
	@Environment(\.isEnabled) private var isEnabled
	@Environment(\.colorScheme) private var colorScheme

	func makeBody(configuration: Configuration) -> some View {
		HStack(spacing: 3) {
			glyph(configuration.isPressed)
			configuration.label
				.font(.system(size: 13))
				.foregroundStyle(ink.opacity(isEnabled ? 1 : 0.35))
		}
		.contentShape(Rectangle())
	}

	private var ink: Color {
		colorScheme == .dark ? .white : .black
	}
}
