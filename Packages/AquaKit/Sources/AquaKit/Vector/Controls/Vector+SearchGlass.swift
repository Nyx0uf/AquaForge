import SwiftUI

extension Vector {
	/// Vector redraw of the search field's magnifying glass (search_glass, 21×15 design space).
	public struct SearchGlass: View {
		var scale: CGFloat

		/// `scale` multiplies the original 21×15-point size.
		public init(scale: CGFloat = 1) {
			self.scale = scale
		}

		public var body: some View {
			Canvas { ctx, canvasSize in
				let s = canvasSize.width / 21
				ctx.scaleBy(x: s, y: s)
				let ink = GraphicsContext.Shading.color(.black.opacity(0.58))
				ctx.stroke(Path(ellipseIn: CGRect(x: 4.9, y: 3.9, width: 5.2, height: 5.2)), with: ink, lineWidth: 1.6)
				var handle = Path()
				handle.move(to: CGPoint(x: 9.7, y: 8.7))
				handle.addLine(to: CGPoint(x: 11.9, y: 10.9))
				ctx.stroke(handle, with: ink, style: StrokeStyle(lineWidth: 1.7, lineCap: .round))
			}
			.frame(width: 21 * scale, height: 15 * scale)
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}
	}
}
