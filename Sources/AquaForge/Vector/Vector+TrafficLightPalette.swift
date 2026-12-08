import SwiftUI

extension Vector {
	/// Colours of one window button, sampled from the 14×16 `tl_*` artwork.
	public struct TrafficLightPalette: Sendable {
		/// Saturated base gradient, one stop per pixel row (rows 1…13), sampled off-centre (x = 4) where the
		/// top highlight and bottom glow don't reach.
		public var fill: [Gradient.Stop]
		/// Rim colour at the top.
		public var rimTop: Color
		/// Rim colour at the sides; the body also darkens toward it near the rim.
		public var rimSide: Color
		/// Rim colour at the bottom.
		public var rimBottom: Color
		/// Colour of the ×, − or + shown on rollover and while pressed.
		public var symbol: Color
		/// Light colour of the glow in the lower half, centred under the middle.
		public var glow: Color
		/// Strength of the white highlight across the top, 0…1.
		public var highlight: Double
		/// Shadow peeking out under the bottom edge; mid grey unless given.
		public var shadow: Color

		public init(
			fill: [Gradient.Stop],
			rimTop: Color,
			rimSide: Color,
			rimBottom: Color,
			symbol: Color,
			glow: Color,
			highlight: Double = 1,
			shadow: Color? = nil
		) {
			self.fill = fill
			self.rimTop = rimTop
			self.rimSide = rimSide
			self.rimBottom = rimBottom
			self.symbol = symbol
			self.glow = glow
			self.highlight = highlight
			self.shadow = shadow ?? Color(artworkWhite: 0.6, opacity: 0.7)
		}

		/// Builds the body gradient from the sampled rows 1…13 of the 14-point circle.
		static func rows(_ colors: [UInt32]) -> [Gradient.Stop] {
			colors.enumerated().map { index, hex in
				.init(color: Color(artworkHex: hex), location: (1.5 + CGFloat(index)) / 14)
			}
		}

		/// Red close button, from tl_close_Untagged.
		public static let close = TrafficLightPalette(
			fill: rows([
				0x793836,
				0xB24F4C,
				0xD64842,
				0xE73C32,
				0xF43E32,
				0xFC4D42,
				0xFF625A,
				0xFF7973,
				0xFF8D89,
				0xFF9E9B,
				0xFBA7A5,
				0xD49F9F,
				0xAE8686
			]),
			rimTop: Color(artworkHex: 0x6D3331),
			rimSide: Color(artworkHex: 0x9F3735),
			rimBottom: Color(artworkHex: 0xA08384),
			symbol: Color(artworkHex: 0x9B3A35),
			glow: Color(artworkHex: 0xFEBBBA)
		)

		/// Yellow minimize button, from tl_min_Untagged.
		public static let minimize = TrafficLightPalette(
			fill: rows([
				0x9C4E21,
				0xCD793F,
				0xDF8D47,
				0xE79B4C,
				0xF0B05B,
				0xF7C36A,
				0xFBD075,
				0xFDDA7D,
				0xFDE082,
				0xFDE486,
				0xFDE586,
				0xD9BA6C,
				0x937756
			]),
			rimTop: Color(artworkHex: 0x8B4115),
			rimSide: Color(artworkHex: 0xB96325),
			rimBottom: Color(artworkHex: 0x8C7765),
			symbol: Color(artworkHex: 0x854020),
			glow: Color(artworkHex: 0xFEEA87)
		)

		/// Green zoom button, from tl_zoom_Untagged.
		public static let zoom = TrafficLightPalette(
			fill: rows([
				0x4A7432,
				0x6A9C4A,
				0x75AA4D,
				0x7AB74D,
				0x8AC759,
				0x98D164,
				0xA5D86D,
				0xB2DD77,
				0xBCE17F,
				0xC1E385,
				0xBFDF84,
				0x9DB86D,
				0x91A383
			]),
			rimTop: Color(artworkHex: 0x44682E),
			rimSide: Color(artworkHex: 0x598142),
			rimBottom: Color(artworkHex: 0x8E9A86),
			symbol: Color(artworkHex: 0x25571E),
			glow: Color(artworkHex: 0xD2EA93)
		)

		/// Any button in an inactive window, from tl_*_inactive: grey, drawn at 60% opacity by the glyph.
		public static let inactive = TrafficLightPalette(
			fill: rows([
				0x434343,
				0x6A6A6A,
				0x7D7D7D,
				0x7E7E7E,
				0x828282,
				0x868686,
				0x898989,
				0x8D8D8D,
				0x919191,
				0x949494,
				0x959595,
				0x848484,
				0x6E6E6E
			]),
			rimTop: Color(artworkHex: 0x363636),
			rimSide: Color(artworkHex: 0x595959),
			rimBottom: Color(artworkHex: 0x646464),
			symbol: .clear,
			glow: Color(artworkHex: 0x9A9A9A),
			highlight: 0.35,
			shadow: Color(artworkWhite: 0.38, opacity: 0.75)
		)
	}
}
