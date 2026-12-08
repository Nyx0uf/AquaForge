import SwiftUI

extension Vector {
	/// Vector redraw of one segment's artwork, without its label.
	///
	/// Fills its frame (24 points tall at 1x): drawn in the original 24-point-tall design space and scaled
	/// by `height / 24`. Square ends run to the frame's edge, so segments and separators butt together.
	public struct SegmentGlyph: View {
		var position: SegmentPosition
		var selected: Bool
		var pressed: Bool

		/// Top and height of the glass body in the 24-point design space.
		nonisolated static let glassTop: CGFloat = 1
		nonisolated static let glassHeight: CGFloat = 20

		public init(position: SegmentPosition, selected: Bool = false, pressed: Bool = false) {
			self.position = position
			self.selected = selected
			self.pressed = pressed
		}

		public var body: some View {
			Canvas { ctx, canvasSize in
				let s = canvasSize.height / 24
				ctx.scaleBy(x: s, y: s)
				let palette: SegmentPalette = switch (selected, pressed) {
					case (true, true):
						.bluePressed

					case (true, false):
						.blue

					case (false, true):
						.clearPressed

					case (false, false):
						.clear
				}
				Self.draw(
					width: canvasSize.width / s,
					leading: position == .first || position == .only,
					trailing: position == .last || position == .only,
					palette: palette,
					context: &ctx
				)
			}
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}

		/// Draws a segment `width` design points wide; `leading` and `trailing` round that end.
		static func draw(width: CGFloat, leading: Bool, trailing: Bool, palette p: SegmentPalette, context ctx: inout GraphicsContext) {
			// Square ends overshoot the frame so the blurred shadow stays even up to the edge; the clip keeps
			// that overshoot off the neighbouring segment (a Canvas draws outside its bounds otherwise).
			ctx.clip(to: Path(CGRect(x: 0, y: 0, width: width, height: 24)))
			let minX: CGFloat = leading ? 2 : -3
			let maxX: CGFloat = trailing ? width - 2 : width + 3
			let rect = CGRect(x: minX, y: glassTop, width: maxX - minX, height: glassHeight)
			let radius: CGFloat = 4
			let shape = UnevenRoundedRectangle(
				topLeadingRadius: leading ? radius : 0,
				bottomLeadingRadius: leading ? radius : 0,
				bottomTrailingRadius: trailing ? radius : 0,
				topTrailingRadius: trailing ? radius : 0
			)

			// 1. Tight drop shadow along the bottom edge.
			ctx.drawLayer { layer in
				layer.addFilter(.blur(radius: 0.7))
				layer.translateBy(x: 0, y: 1)
				layer.fill(shape.path(in: rect), with: .color(.black.opacity(0.8)))
			}

			// 2. Glass body: the sampled vertical gradient, shaded just inside the rounded ends.
			ctx.drawLayer { g in
				g.clip(to: shape.path(in: rect))
				g.fill(shape.path(in: rect), with: .linearGradient(
					Gradient(stops: p.fill),
					startPoint: CGPoint(x: rect.midX, y: rect.minY),
					endPoint: CGPoint(x: rect.midX, y: rect.maxY)
				))
				let shade = Gradient(colors: [p.endShade, p.endShade.opacity(0)])
				let reach: CGFloat = 3.5
				if leading {
					g.fill(Path(CGRect(x: rect.minX, y: rect.minY, width: reach, height: rect.height)), with: .linearGradient(
						shade,
						startPoint: CGPoint(x: rect.minX, y: rect.midY),
						endPoint: CGPoint(x: rect.minX + reach, y: rect.midY)
					))
				}
				if trailing {
					g.fill(Path(CGRect(x: rect.maxX - reach, y: rect.minY, width: reach, height: rect.height)), with: .linearGradient(
						shade,
						startPoint: CGPoint(x: rect.maxX, y: rect.midY),
						endPoint: CGPoint(x: rect.maxX - reach, y: rect.midY)
					))
				}
			}

			// 3. Rim: dark along the top, lightening down the rounded ends, gone at the bottom.
			ctx.stroke(
				shape.inset(by: 0.5).path(in: rect),
				with: .linearGradient(
					Gradient(stops: [
						.init(color: p.rimTop, location: 0),
						.init(color: p.rimTop, location: 0.05),
						.init(color: p.rimSideTop, location: 0.2),
						.init(color: p.rimSideBottom, location: 0.85),
						.init(color: p.rimSideBottom.opacity(0), location: 0.95)
					]),
					startPoint: CGPoint(x: rect.midX, y: rect.minY),
					endPoint: CGPoint(x: rect.midX, y: rect.maxY)
				),
				lineWidth: 1
			)
		}
	}
}
