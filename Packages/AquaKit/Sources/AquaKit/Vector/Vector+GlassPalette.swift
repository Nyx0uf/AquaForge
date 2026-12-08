import SwiftUI

extension Vector {
	public struct GlassPalette: Sendable {
		public var fill: [Gradient.Stop] // vertical body gradient
		public var edge: Color // darkening toward the rim
		public var glow: Color // bright bottom "caustic" glow
		public var borderTop: Color
		public var borderBottom: Color

		public init(fill: [Gradient.Stop], edge: Color, glow: Color, borderTop: Color, borderBottom: Color) {
			self.fill = fill
			self.edge = edge
			self.glow = glow
			self.borderTop = borderTop
			self.borderBottom = borderBottom
		}

		/// Unselected / "clear" Aqua glass.
		public static let clear = GlassPalette(
			fill: [
				.init(color: Color(white: 0.90), location: 0),
				.init(color: Color(white: 0.89), location: 0.45),
				.init(color: Color(white: 0.97), location: 0.80),
				.init(color: .white, location: 1)
			],
			edge: Color(white: 0.70),
			glow: .white,
			borderTop: Color(white: 0.30),
			borderBottom: Color(white: 0.75, opacity: 0)
		)

		/// Selected / "blue" Aqua glass.
		public static let blue = GlassPalette(
			fill: [
				.init(color: Color(hex: 0x3F86D3), location: 0),
				.init(color: Color(hex: 0x5AA6E4), location: 0.45),
				.init(color: Color(hex: 0x9DD0FC), location: 0.75),
				.init(color: Color(hex: 0xC8F6FF), location: 1)
			],
			edge: Color(hex: 0x0B5FB0),
			glow: Color(hex: 0xD0FEFF),
			borderTop: Color(hex: 0x10226E),
			borderBottom: Color(hex: 0x1C5496, opacity: 0.35)
		)
	}
}
