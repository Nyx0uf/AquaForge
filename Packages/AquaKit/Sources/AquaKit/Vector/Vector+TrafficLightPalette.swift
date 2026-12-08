import SwiftUI

extension Vector {
	/// Colours of one window button, sampled from the 14×16 `tl_*` artwork.
	public struct TrafficLightPalette: Sendable {
		/// Vertical body gradient down the middle column, one stop per pixel row (rows 1…13 below the rim).
		public var fill: [Gradient.Stop]
		/// Rim colour at the top.
		public var rimTop: Color
		/// Rim colour at the sides; the body also darkens toward it near the rim.
		public var rimSide: Color
		/// Rim colour at the bottom.
		public var rimBottom: Color
		/// Colour of the ×, − or + shown on rollover and while pressed.
		public var symbol: Color
		/// Shadow peeking out under the bottom edge.
		public var shadow: Color

		public init(
			fill: [Gradient.Stop],
			rimTop: Color,
			rimSide: Color,
			rimBottom: Color,
			symbol: Color,
			shadow: Color = Color(white: 0.64, opacity: 0.75)
		) {
			self.fill = fill
			self.rimTop = rimTop
			self.rimSide = rimSide
			self.rimBottom = rimBottom
			self.symbol = symbol
			self.shadow = shadow
		}

		/// Builds the body gradient from the sampled rows 1…13 of the 14-point circle.
		static func rows(_ colors: [UInt32]) -> [Gradient.Stop] {
			colors.enumerated().map { index, hex in
				.init(color: Color(hex: hex), location: (1.5 + CGFloat(index)) / 14)
			}
		}

		/// Red close button, from tl_close_Untagged.
		public static let close = TrafficLightPalette(
			fill: rows([
				0x9C6967,
				0xF5DFDF,
				0xF0ABAA,
				0xF26964,
				0xFA483D,
				0xFE544A,
				0xFF736D,
				0xFF918E,
				0xFFA7A4,
				0xFFB5B3,
				0xFEBBBA,
				0xEFB7B5,
				0xC99897
			]),
			rimTop: Color(hex: 0x6D3331),
			rimSide: Color(hex: 0x9F3735),
			rimBottom: Color(hex: 0xA08384),
			symbol: Color(hex: 0x9B3A35)
		)

		/// Yellow minimize button, from tl_min_Untagged.
		public static let minimize = TrafficLightPalette(
			fill: rows([
				0xB97E5C,
				0xF4E7D8,
				0xF1D0B0,
				0xF0BB7D,
				0xF5BE6B,
				0xFACC71,
				0xFDD97C,
				0xFDE383,
				0xFEE886,
				0xFFEA87,
				0xFEEA87,
				0xF5DD81,
				0xCAA65C
			]),
			rimTop: Color(hex: 0x8B4115),
			rimSide: Color(hex: 0xB96325),
			rimBottom: Color(hex: 0x8C7765),
			symbol: Color(hex: 0x854020)
		)

		/// Green zoom button, from tl_zoom_Untagged.
		public static let zoom = TrafficLightPalette(
			fill: rows([
				0x729D5E,
				0xE0EAD7,
				0xBDD7AB,
				0x98C875,
				0x92CB61,
				0xA0D468,
				0xB3DD76,
				0xC4E484,
				0xCDE88E,
				0xD2EA93,
				0xCEE792,
				0xBAD483,
				0x96B06B
			]),
			rimTop: Color(hex: 0x44682E),
			rimSide: Color(hex: 0x598142),
			rimBottom: Color(hex: 0x8E9A86),
			symbol: Color(hex: 0x25571E)
		)

		/// Any button in an inactive window, from tl_*_inactive: grey, drawn at 60% opacity by the glyph.
		public static let inactive = TrafficLightPalette(
			fill: rows([
				0x5C5C5C,
				0x959595,
				0x8D8D8D,
				0x868686,
				0x848484,
				0x878787,
				0x8C8C8C,
				0x929292,
				0x969696,
				0x989898,
				0x9A9A9A,
				0x949494,
				0x7B7B7B
			]),
			rimTop: Color(hex: 0x363636),
			rimSide: Color(hex: 0x595959),
			rimBottom: Color(hex: 0x646464),
			symbol: .clear,
			shadow: Color(white: 0.42, opacity: 0.66)
		)
	}
}
