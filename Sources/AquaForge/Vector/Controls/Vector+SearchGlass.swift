import SwiftUI

extension Vector {
	/// Vector redraw of the search field's magnifying glass (search_glass, 21×15 design space).
	public struct SearchGlass: View {
		/// Width in points; the height follows the 21×15 design.
		var size: CGFloat

		/// - Parameter size: width in points, 21 at 1x; the height follows the 21×15 design.
		public init(size: CGFloat = 21) {
			self.size = size
		}

		/// `scale` multiplies the original 21×15-point size.
		@available(*, deprecated, message: "Use init(size:), with size = 21 × scale.")
		public init(scale: CGFloat) {
			self.size = 21 * scale
		}

		public var body: some View {
			Canvas { ctx, canvasSize in
				let s = canvasSize.width / 21
				ctx.scaleBy(x: s, y: s)
				let ink = GraphicsContext.Shading.color(.black.opacity(0.56))
				let lens = Path(ellipseIn: CGRect(x: 4.9, y: 3.9, width: 5.2, height: 5.6))
				// The original lens is faintly shaded inside the ring.
				ctx.fill(lens, with: .color(.black.opacity(0.07)))
				ctx.stroke(lens, with: ink, lineWidth: 1.7)
				var handle = Path()
				handle.move(to: CGPoint(x: 9.6, y: 8.8))
				handle.addLine(to: CGPoint(x: 12.9, y: 11.9))
				ctx.stroke(handle, with: .color(.black.opacity(0.66)), lineWidth: 1.7)
			}
			.frame(width: size, height: size * 15 / 21)
			// Dimmed in a dark window when used on its own; inside `SearchField`, which forces a light scheme and
			// dims the whole field, this sees light and leaves it alone.
			.modifier(DarkArtwork())
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}
	}
}
