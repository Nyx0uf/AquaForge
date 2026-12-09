import SwiftUI

extension Vector {
	/// Vector redraw of the search field's clear button glyph (search_cancel, 15×15 design space):
	/// a translucent dark disc with a white cross.
	public struct SearchCancel: View {
		/// Width and height in points.
		var size: CGFloat

		/// - Parameter size: width and height in points, 15 at 1x.
		public init(size: CGFloat = 15) {
			self.size = size
		}

		/// `scale` multiplies the original 15×15-point size.
		@available(*, deprecated, message: "Use init(size:), with size = 15 × scale.")
		public init(scale: CGFloat) {
			self.size = 15 * scale
		}

		public var body: some View {
			Canvas { ctx, canvasSize in
				let s = canvasSize.width / 15
				ctx.scaleBy(x: s, y: s)
				ctx.fill(Path(ellipseIn: CGRect(x: 3, y: 3, width: 9, height: 9)), with: .color(.black.opacity(0.3)))
				var cross = Path()
				cross.move(to: CGPoint(x: 5.6, y: 5.6))
				cross.addLine(to: CGPoint(x: 9.4, y: 9.4))
				cross.move(to: CGPoint(x: 9.4, y: 5.6))
				cross.addLine(to: CGPoint(x: 5.6, y: 9.4))
				ctx.stroke(cross, with: .color(.white), lineWidth: 1.1)
			}
			.frame(width: size, height: size)
			// Dimmed in a dark window when used on its own; inside `SearchField`, which forces a light scheme and
			// dims the whole field, this sees light and leaves it alone.
			.modifier(DarkArtwork())
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}
	}
}
