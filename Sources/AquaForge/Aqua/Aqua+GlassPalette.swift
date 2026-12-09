import SwiftUI

extension Aqua {
	/// Colours and strengths of one `Glass` look, such as a blue or graphite radio in one state.
	struct GlassPalette: Sendable {
		/// Vertical body gradient, from the top of the shape (0) to its bottom (1).
		var fill: [Gradient.Stop]
		/// Darkening toward the rim.
		var edge: Color
		/// Bright "caustic" glow at the bottom of the body.
		var glow: Color
		/// Rim colour at the top of the shape, when `rim` is nil.
		var borderTop: Color
		/// Rim colour at the bottom of the shape, when `rim` is nil.
		var borderBottom: Color
		/// Opacity of the black wash over the body while the control is pressed.
		var pressedShade: Double
		/// Where the rim darkening starts, as a fraction of the radius from the center.
		var edgeStart: CGFloat
		/// Opacity of `edge` at the rim.
		var edgeOpacity: Double
		/// Vertical stretch of the rim darkening: 1 darkens evenly all round, more darkens mostly the sides.
		var edgeStretch: CGFloat
		/// Opacity of the white specular highlight at its top.
		var highlightOpacity: Double
		/// Rim colours from the top of the shape (0) to its bottom (1). Nil uses `borderTop` fading to `borderBottom`.
		var rim: [Gradient.Stop]?

		init(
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
	}
}
