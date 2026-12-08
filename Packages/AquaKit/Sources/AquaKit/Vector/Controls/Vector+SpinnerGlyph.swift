import SwiftUI

extension Vector {
	/// Vector redraw of one frame of the spinner (spinner.png, 32×32 design space): 12 black spokes fading
	/// anticlockwise from the darkest one.
	public struct SpinnerGlyph: View {
		var step: Int
		var size: CGFloat

		/// Opacity of each spoke, darkest first, going anticlockwise; sampled from spinner.png.
		nonisolated static let opacities: [Double] = [1, 0.871, 0.749, 0.639, 0.529, 0.451, 0.369, 0.31, 0.251, 0.22, 0.188, 0.169]

		/// - Parameters:
		///   - step: animation frame, 0…11; the darkest spoke sits `step` × 30° clockwise from the top.
		///   - size: side of the square, 32 points at 1x.
		public init(step: Int = 0, size: CGFloat = 32) {
			self.step = step
			self.size = size
		}

		public var body: some View {
			Canvas { ctx, canvasSize in
				let s = canvasSize.width / 32
				ctx.scaleBy(x: s, y: s)
				ctx.translateBy(x: 16, y: 16)
				var spoke = Path()
				spoke.move(to: CGPoint(x: 0, y: -8.8))
				spoke.addLine(to: CGPoint(x: 0, y: -14.6))
				for position in 0..<12 {
					let fade = ((step - position) % 12 + 12) % 12
					var layer = ctx
					layer.rotate(by: .degrees(Double(position) * 30))
					layer.stroke(
						spoke,
						with: .color(.black.opacity(Self.opacities[fade])),
						style: StrokeStyle(lineWidth: 2.75, lineCap: .round)
					)
				}
			}
			.frame(width: size, height: size)
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}
	}
}
