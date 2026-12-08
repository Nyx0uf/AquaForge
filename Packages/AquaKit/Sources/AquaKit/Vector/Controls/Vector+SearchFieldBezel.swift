import SwiftUI

extension Vector {
	/// Vector redraw of the search field's capsule bezel (search_bezel_1…3), without its icons or text.
	///
	/// Fills its frame (22 points tall at 1x): drawn in the original 22-point-tall design space and scaled
	/// by `height / 22`; the width stretches like the bitmap's middle slice.
	public struct SearchFieldBezel: View {
		public init() {}

		public var body: some View {
			Canvas { ctx, canvasSize in
				let s = canvasSize.height / 22
				ctx.scaleBy(x: s, y: s)
				let rect = CGRect(x: 0, y: 0, width: max(canvasSize.width / s, 22), height: 22)
				let capsule = Capsule()
				let top = CGPoint(x: rect.midX, y: rect.minY)
				let bottom = CGPoint(x: rect.midX, y: rect.maxY)

				// 1. White field.
				ctx.fill(capsule.path(in: rect), with: .color(.white))

				// 2. Inner shadow: two rows deep along the top (d8, then fa), deeper down the rounded ends.
				ctx.drawLayer { layer in
					layer.clip(to: capsule.path(in: rect))
					layer.addFilter(.blur(radius: 0.7))
					layer.stroke(
						capsule.path(in: rect.insetBy(dx: 1, dy: 1)),
						with: .linearGradient(
							Gradient(stops: [
								.init(color: Color(hex: 0xBDBDBD), location: 0.05),
								.init(color: Color(hex: 0xD8D8D8), location: 0.2),
								.init(color: Color(hex: 0xF0F0F0), location: 0.4),
								.init(color: .white, location: 0.55)
							]),
							startPoint: top,
							endPoint: bottom
						),
						lineWidth: 2
					)
				}

				// 3. Rim: dark grey at the top, lightening to the bottom.
				ctx.stroke(
					capsule.path(in: rect.insetBy(dx: 0.5, dy: 0.5)),
					with: .linearGradient(
						Gradient(colors: [Color(hex: 0x838383), Color(hex: 0xBFBFBF), Color(hex: 0xE1E1E1)]),
						startPoint: top,
						endPoint: bottom
					),
					lineWidth: 1
				)
			}
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}
	}
}
