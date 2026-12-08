import SwiftUI

/// Layout shared by checkbox and radio rows of both families: glyph + 13pt label.
struct GlyphRowStyle<Glyph: View>: ButtonStyle {
	let glyph: (_ pressed: Bool) -> Glyph
	@Environment(\.isEnabled) private var isEnabled

	func makeBody(configuration: Configuration) -> some View {
		HStack(spacing: 3) {
			glyph(configuration.isPressed)
			configuration.label
				.font(.system(size: 13))
				.foregroundStyle(isEnabled ? Color.black : Color.black.opacity(0.35))
		}
		.contentShape(Rectangle())
	}
}
