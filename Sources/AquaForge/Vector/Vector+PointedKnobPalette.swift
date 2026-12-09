import SwiftUI

extension Vector {
	/// Colours of the pointed slider knob in one state, sampled row by row from its 19×22 artwork.
	///
	/// Each array has one colour per pixel row, rows 2 (the point) to 18 (the bottom rim), as 0xRRGGBB.
	struct PointedKnobPalette: Sendable {
		/// The body, down its middle column.
		let centre: [UInt32]
		/// The rim; its last row is the bottom edge.
		let rim: [UInt32]
		/// The 1-point band just inside the rim.
		let inner: [UInt32]
		/// The next band in, where the sides still shade toward the middle's colour.
		let innerSecond: [UInt32]
		/// Opacity of the drop shadow in the row right under the knob, where it is darkest.
		let shadow: Double
		/// Opacity of the drop shadow in the next row down, where it fades out.
		let shadowBelow: Double

		/// A vertical gradient through `colors`, one stop at the middle of each pixel row, for a shading that runs
		/// from y = 2 to y = 19 in the knob's design space.
		///
		/// The colours are the PNG's own values, drawn as sRGB: the bitmap knob loads as sRGB too, so the two match
		/// on screen. The knob is flat fills, with no glass highlight to make up for `Color(artworkHex:)`'s darkening.
		static func rows(_ colors: [UInt32]) -> Gradient {
			Gradient(stops: colors.enumerated().map { index, hex in
				Gradient.Stop(color: Color(hex: hex), location: (CGFloat(index) + 0.5) / CGFloat(colors.count))
			})
		}
	}
}
