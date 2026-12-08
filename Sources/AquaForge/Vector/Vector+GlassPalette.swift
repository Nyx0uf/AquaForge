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
		/// Where the rim darkening starts, as a fraction of the radius from the center.
		public var edgeStart: CGFloat
		/// Opacity of `edge` at the rim.
		public var edgeOpacity: Double
		/// Vertical stretch of the rim darkening: 1 darkens evenly all round, more darkens mostly the sides.
		public var edgeStretch: CGFloat
		/// Opacity of the white specular highlight at its top.
		public var highlightOpacity: Double
		/// Rim colours from the top of the shape (0) to its bottom (1). Nil uses `borderTop` fading to `borderBottom`.
		public var rim: [Gradient.Stop]?

		public init(
			fill: [Gradient.Stop],
			edge: Color,
			glow: Color,
			borderTop: Color,
			borderBottom: Color,
			pressedShade: Double = 0.18,
			edgeStart: CGFloat = 0.62,
			edgeOpacity: Double = 0.85,
			edgeStretch: CGFloat = 1,
			highlightOpacity: Double = 0.95,
			rim: [Gradient.Stop]? = nil
		) {
			self.fill = fill
			self.edge = edge
			self.glow = glow
			self.borderTop = borderTop
			self.borderBottom = borderBottom
			self.pressedShade = pressedShade
			self.edgeStart = edgeStart
			self.edgeOpacity = edgeOpacity
			self.edgeStretch = edgeStretch
			self.highlightOpacity = highlightOpacity
			self.rim = rim
		}

		/// Unselected radio glass, sampled from rb_clear_active+off: a dark grey rim that fades out
		/// toward the bottom, where the radio's crisp shadow takes over.
		/// Colours use the artwork initializers so they reach the screen at the PNG's values.
		public static let clear = GlassPalette(
			fill: [
				.init(color: Color(artworkWhite: 0.90), location: 0),
				.init(color: Color(artworkWhite: 0.89), location: 0.45),
				.init(color: Color(artworkWhite: 0.97), location: 0.80),
				.init(color: Color(artworkWhite: 1), location: 1)
			],
			edge: Color(artworkWhite: 0.70),
			glow: .white,
			borderTop: Color(artworkWhite: 0.42),
			borderBottom: Color(artworkWhite: 0.75, opacity: 0),
			rim: [
				.init(color: Color(artworkHex: 0x6B6B6B), location: 0.04),
				.init(color: Color(artworkHex: 0x777777), location: 0.2),
				.init(color: Color(artworkHex: 0x828282), location: 0.39),
				.init(color: Color(artworkHex: 0x939393), location: 0.54),
				.init(color: Color(artworkHex: 0x8C8C8C), location: 0.7),
				.init(color: Color(artworkHex: 0x9A9A9A, opacity: 0), location: 0.84)
			]
		)

		/// Selected radio glass, sampled from rb_blue_active+on: a navy rim turning saturated blue
		/// down the sides, then grey-blue and fading out toward the bottom.
		public static let blue = GlassPalette(
			fill: [
				.init(color: Color(artworkHex: 0x3F86D3), location: 0),
				.init(color: Color(artworkHex: 0x5AA6E4), location: 0.45),
				.init(color: Color(artworkHex: 0x9DD0FC), location: 0.75),
				.init(color: Color(artworkHex: 0xC8F6FF), location: 1)
			],
			edge: Color(artworkHex: 0x0B5FB0),
			glow: Color(artworkHex: 0xD0FEFF),
			borderTop: Color(artworkHex: 0x10226E),
			borderBottom: Color(artworkHex: 0x1C5496, opacity: 0.35),
			rim: [
				.init(color: Color(artworkHex: 0x2D398A), location: 0.04),
				.init(color: Color(artworkHex: 0x0F3592), location: 0.18),
				.init(color: Color(artworkHex: 0x0D52AB), location: 0.32),
				.init(color: Color(artworkHex: 0x1659A8), location: 0.46),
				.init(color: Color(artworkHex: 0x1963B0), location: 0.54),
				.init(color: Color(artworkHex: 0x436D9E), location: 0.61),
				.init(color: Color(artworkHex: 0x647081), location: 0.7),
				.init(color: Color(artworkHex: 0x6D7A8A, opacity: 0), location: 0.84)
			]
		)

		/// Unchecked checkbox glass, sampled from cb_clear_active+off: near-white with a grey waist,
		/// a light inner row along the bottom, and a dark grey bottom rim.
		/// Colours use the artwork initializers so they reach the screen at the PNG's values.
		public static let checkboxClear = GlassPalette(
			fill: [
				.init(color: Color(artworkWhite: 0.99), location: 0),
				.init(color: Color(artworkWhite: 0.98), location: 0.19),
				.init(color: Color(artworkWhite: 0.95), location: 0.35),
				.init(color: Color(artworkWhite: 0.91), location: 0.44),
				.init(color: Color(artworkWhite: 0.92), location: 0.54),
				.init(color: Color(artworkWhite: 0.97), location: 0.68),
				.init(color: Color(artworkWhite: 1), location: 0.79),
				.init(color: Color(artworkWhite: 1), location: 0.85),
				.init(color: Color(artworkHex: 0xE5E5E5), location: 0.87)
			],
			edge: Color(artworkWhite: 0.93),
			glow: .clear,
			borderTop: Color(artworkWhite: 0.51),
			borderBottom: Color(artworkWhite: 0.46),
			pressedShade: 0.09,
			highlightOpacity: 0.5,
			rim: [
				.init(color: Color(artworkHex: 0x838383), location: 0.07),
				.init(color: Color(artworkHex: 0x8C8C8C), location: 0.32),
				.init(color: Color(artworkHex: 0x9C9C9C), location: 0.46),
				.init(color: Color(artworkHex: 0xACACAC), location: 0.61),
				.init(color: Color(artworkHex: 0xBCBCBC), location: 0.75),
				.init(color: Color(artworkHex: 0x969696), location: 0.82),
				.init(color: Color(artworkHex: 0x878787), location: 0.89),
				.init(color: Color(artworkHex: 0x757575), location: 0.93)
			]
		)

		/// Checked or mixed checkbox glass, sampled from cb_blue_active+onchecked and +mixed:
		/// a navy top rim, saturated blue sides, a light cyan inner row, and a dark grey bottom rim.
		public static let checkboxBlue = GlassPalette(
			fill: [
				.init(color: Color(artworkHex: 0xDEEBF6), location: 0.07),
				.init(color: Color(artworkHex: 0xC4DBF0), location: 0.18),
				.init(color: Color(artworkHex: 0xACCFEE), location: 0.25),
				.init(color: Color(artworkHex: 0x9DC7EB), location: 0.32),
				.init(color: Color(artworkHex: 0x6BA8DD), location: 0.43),
				.init(color: Color(artworkHex: 0x79B6EA), location: 0.54),
				.init(color: Color(artworkHex: 0x8DC3F2), location: 0.61),
				.init(color: Color(artworkHex: 0x9FD2FE), location: 0.68),
				.init(color: Color(artworkHex: 0xB6E5FF), location: 0.75),
				.init(color: Color(artworkHex: 0xC8F7FF), location: 0.82),
				.init(color: Color(artworkHex: 0xC6F4FB), location: 0.89)
			],
			edge: Color(artworkHex: 0x4A96D8),
			glow: Color(artworkHex: 0xC8F7FF),
			borderTop: Color(artworkHex: 0x2E3793),
			borderBottom: Color(artworkHex: 0x757575),
			pressedShade: 0.1,
			edgeStart: 0.8,
			edgeOpacity: 0.35,
			highlightOpacity: 0,
			rim: [
				.init(color: Color(artworkHex: 0x2E3793), location: 0.07),
				.init(color: Color(artworkHex: 0x173996), location: 0.18),
				.init(color: Color(artworkHex: 0x0B44A3), location: 0.32),
				.init(color: Color(artworkHex: 0x1557AF), location: 0.46),
				.init(color: Color(artworkHex: 0x236BBD), location: 0.61),
				.init(color: Color(artworkHex: 0x4B8BCD), location: 0.75),
				.init(color: Color(artworkHex: 0x6B85A2), location: 0.82),
				.init(color: Color(artworkHex: 0x878888), location: 0.89),
				.init(color: Color(artworkHex: 0x757575), location: 0.93)
			]
		)

		/// Round blue slider knob, sampled row by row from slider_knob_active: a white top, a deep blue
		/// waist, saturated blue toward the edges, and a navy rim all the way round.
		/// Colours use the artwork initializers so they reach the screen at the PNG's values.
		public static let sliderKnob = GlassPalette(
			fill: [
				.init(color: Color(artworkHex: 0xF4F7FA), location: 0.03),
				.init(color: Color(artworkHex: 0xEEF3F8), location: 0.09),
				.init(color: Color(artworkHex: 0xE1EBF6), location: 0.16),
				.init(color: Color(artworkHex: 0xCBDFF2), location: 0.22),
				.init(color: Color(artworkHex: 0xBBD6EF), location: 0.28),
				.init(color: Color(artworkHex: 0xACCFED), location: 0.34),
				.init(color: Color(artworkHex: 0x9BC5EB), location: 0.41),
				.init(color: Color(artworkHex: 0x82B8E7), location: 0.47),
				.init(color: Color(artworkHex: 0x7DB6E7), location: 0.53),
				.init(color: Color(artworkHex: 0x83BBEB), location: 0.59),
				.init(color: Color(artworkHex: 0x93C7F4), location: 0.66),
				.init(color: Color(artworkHex: 0xA8D9FF), location: 0.72),
				.init(color: Color(artworkHex: 0xBFEEFF), location: 0.78),
				.init(color: Color(artworkHex: 0xCAF9FF), location: 0.84),
				.init(color: Color(artworkHex: 0xCAF9FF), location: 1)
			],
			edge: Color(artworkHex: 0x0050B0),
			glow: .clear,
			borderTop: Color(artworkHex: 0x3842A1),
			borderBottom: Color(artworkHex: 0x5064B6),
			pressedShade: 0.12,
			edgeStart: 0.33,
			edgeOpacity: 1,
			edgeStretch: 3,
			highlightOpacity: 0,
			rim: [
				.init(color: Color(artworkHex: 0x3842A1), location: 0.03),
				.init(color: Color(artworkHex: 0x3B479E), location: 0.16),
				.init(color: Color(artworkHex: 0x0E3AA3), location: 0.28),
				.init(color: Color(artworkHex: 0x132B8C), location: 0.41),
				.init(color: Color(artworkHex: 0x10349F), location: 0.5),
				.init(color: Color(artworkHex: 0x1D3B99), location: 0.6),
				.init(color: Color(artworkHex: 0x3C4883), location: 0.66),
				.init(color: Color(artworkHex: 0x425199), location: 0.72),
				.init(color: Color(artworkHex: 0x47539A), location: 0.84),
				.init(color: Color(artworkHex: 0x5064B6), location: 0.97)
			]
		)
	}
}
