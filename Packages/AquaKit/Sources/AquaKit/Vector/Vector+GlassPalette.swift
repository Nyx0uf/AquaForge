import SwiftUI

extension Vector {
	public struct GlassPalette: Sendable {
		public var fill: [Gradient.Stop] // vertical body gradient
		public var edge: Color // darkening toward the rim
		public var glow: Color // bright bottom "caustic" glow
		public var borderTop: Color
		public var borderBottom: Color
		/// Opacity of the black wash over the body while the control is pressed.
		public var pressedShade: Double

		public init(
			fill: [Gradient.Stop],
			edge: Color,
			glow: Color,
			borderTop: Color,
			borderBottom: Color,
			pressedShade: Double = 0.18
		) {
			self.fill = fill
			self.edge = edge
			self.glow = glow
			self.borderTop = borderTop
			self.borderBottom = borderBottom
			self.pressedShade = pressedShade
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

		/// Unchecked checkbox glass, sampled from cb_clear_active+off: near-white with a grey waist.
		public static let checkboxClear = GlassPalette(
			fill: [
				.init(color: Color(white: 0.99), location: 0),
				.init(color: Color(white: 0.95), location: 0.38),
				.init(color: Color(white: 0.91), location: 0.44),
				.init(color: Color(white: 0.91), location: 0.52),
				.init(color: Color(white: 0.95), location: 0.62),
				.init(color: Color(white: 0.99), location: 0.76),
				.init(color: .white, location: 1)
			],
			edge: Color(white: 0.93),
			glow: .white,
			borderTop: Color(white: 0.48),
			borderBottom: Color(white: 0.8),
			pressedShade: 0.09
		)

		/// Checked or mixed checkbox glass, sampled from cb_blue_active+onchecked and +mixed.
		public static let checkboxBlue = GlassPalette(
			fill: [
				.init(color: Color(hex: 0xD8E7F4), location: 0),
				.init(color: Color(hex: 0xBCD6EE), location: 0.15),
				.init(color: Color(hex: 0xA0C9EC), location: 0.3),
				.init(color: Color(hex: 0x69A9E2), location: 0.46),
				.init(color: Color(hex: 0x78B5E9), location: 0.55),
				.init(color: Color(hex: 0x9BCEFB), location: 0.7),
				.init(color: Color(hex: 0xC4F3FF), location: 0.85),
				.init(color: Color(hex: 0xC8F6FB), location: 1)
			],
			edge: Color(hex: 0x6FA6DC),
			glow: Color(hex: 0xC8F7FF),
			borderTop: Color(hex: 0x2E3793),
			borderBottom: Color(hex: 0x4A8ACD, opacity: 0.5),
			pressedShade: 0.1
		)
	}
}
