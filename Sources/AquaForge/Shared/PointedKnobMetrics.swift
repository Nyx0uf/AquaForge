import CoreGraphics

/// Geometry of a slider with tick marks and the pointed knob, shared by both families, in points.
///
/// Measured from slider_thumb_south_Untagged (19×22): a pentagon whose point is at the top, at column 9 from row 2,
/// with its body in rows 8 to 18 and a drop shadow below. The point faces up, so the tick marks sit above the track.
@_spi(Bitmap) public enum PointedKnobMetrics {
	/// Width of the knob artwork.
	@_spi(Bitmap) public static let width: CGFloat = 19
	/// Height of the knob artwork, its drop shadow included.
	static let height: CGFloat = 22
	/// Left edge of the 1-point column the point ends on, from the knob's left edge.
	static let tipX: CGFloat = 9
	/// Length of a tick mark.
	static let tickLength: CGFloat = 4
	/// Top of the knob: one point of space between the ticks and its point, which starts at row 2.
	static let knobTop: CGFloat = 3
	/// Top of the 5-point track, behind the middle of the knob's body.
	static let trackTop: CGFloat = 14
	/// Height of the whole control: the knob reaches lowest.
	static let frameHeight: CGFloat = knobTop + height

	/// `x` rounded to the display's pixel grid, so a tick and the knob's point land on the same pixels and stay crisp.
	static func pixelAligned(_ x: CGFloat, displayScale: CGFloat) -> CGFloat {
		(x * displayScale).rounded() / displayScale
	}
}
