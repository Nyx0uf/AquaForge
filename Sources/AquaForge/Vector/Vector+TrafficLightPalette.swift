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
		/// Colour of the dot the close button shows for unsaved changes; only the dirty palettes set it.
		public var dot: Color

		public init(
			fill: [Gradient.Stop],
			rimTop: Color,
			rimSide: Color,
			rimBottom: Color,
			symbol: Color,
			glow: Color,
			highlight: Double = 1,
			shadow: Color? = nil,
			dot: Color = .clear
		) {
			self.fill = fill
			self.rimTop = rimTop
			self.rimSide = rimSide
			self.rimBottom = rimBottom
			self.symbol = symbol
			self.glow = glow
			self.highlight = highlight
			self.shadow = shadow ?? Color(artworkWhite: 0.6, opacity: 0.7)
			self.dot = dot
		}

		/// Builds the body gradient from rows 1…13 of the 14-point circle. The fitted palettes of every state
		/// are in Vector+TrafficLightPalettes.swift.
		static func rows(_ colors: [UInt32]) -> [Gradient.Stop] {
			colors.enumerated().map { index, hex in
				.init(color: Color(artworkHex: hex), location: (1.5 + CGFloat(index)) / 14)
			}
		}
	}
}
