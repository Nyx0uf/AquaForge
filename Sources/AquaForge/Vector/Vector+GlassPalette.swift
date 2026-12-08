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
	}
}
