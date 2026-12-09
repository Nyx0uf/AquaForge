import SwiftUI

extension Vector {
	/// Shared renderer for the Aqua glass look (radio, checkbox, slider knob): body gradient, rim darkening,
	/// specular highlight, bottom glow and drop shadow, all drawn in the caller's design space.
	public enum Glass {
		/// Draws an Aqua glass blob filling `shape` (a circle for radios, a rounded square for checkboxes).
		/// `pressed` darkens the body by `palette.pressedShade`; the built-in controls pass `false` and a pressed palette instead.
		/// `rimWidth` is in design-space points.
		public static func draw(
			_ shape: Path,
			in rect: CGRect,
			palette p: GlassPalette,
			pressed: Bool,
			shadow: GlassShadow = .soft,
			rimWidth: CGFloat = 0.8,
			context ctx: inout GraphicsContext
		) {
			let d = min(rect.width, rect.height)
			let center = CGPoint(x: rect.midX, y: rect.midY)

			// 1. Drop shadow beneath the glass.
			ctx.drawLayer { layer in
				layer.addFilter(.blur(radius: shadow.blur))
				layer.translateBy(x: rect.midX, y: shadow.offset)
				layer.scaleBy(x: max(rect.width - 2 * shadow.inset, 0) / rect.width, y: 1)
				layer.translateBy(x: -rect.midX, y: 0)
				layer.fill(shape, with: .color(.black.opacity(shadow.opacity)))
			}

			// 2. Glass body, clipped to the shape.
			ctx.drawLayer { g in
				g.clip(to: shape)
				g.fill(shape, with: .linearGradient(
					Gradient(stops: p.fill),
					startPoint: CGPoint(x: center.x, y: rect.minY),
					endPoint: CGPoint(x: center.x, y: rect.maxY)
				))
				// rim darkening, stretched vertically by `edgeStretch` so it can favour the sides
				var edge = g
				edge.translateBy(x: center.x, y: center.y)
				edge.scaleBy(x: 1, y: p.edgeStretch)
				edge.translateBy(x: -center.x, y: -center.y)
				edge.fill(Path(rect.insetBy(dx: -rect.width, dy: -rect.height)), with: .radialGradient(
					Gradient(stops: [
						.init(color: p.edge.opacity(0), location: p.edgeStart),
						.init(color: p.edge.opacity(p.edgeOpacity), location: 1)
					]),
					center: center,
					startRadius: 0,
					endRadius: max(rect.width, rect.height) / 2
				))
				// bottom caustic glow
				g.fill(shape, with: .radialGradient(
					Gradient(colors: [p.glow.opacity(0.9), p.glow.opacity(0)]),
					center: CGPoint(x: center.x, y: rect.maxY - d * 0.12),
					startRadius: 0,
					endRadius: d * 0.45
				))
				// top specular highlight
				let hl = CGRect(
					x: rect.minX + rect.width * 0.17,
					y: rect.minY + d * 0.03,
					width: rect.width * 0.66,
					height: d * 0.40
				)
				g.fill(Path(ellipseIn: hl), with: .linearGradient(
					Gradient(colors: [.white.opacity(p.highlightOpacity), .white.opacity(p.highlightOpacity * 0.16)]),
					startPoint: CGPoint(x: hl.midX, y: hl.minY),
					endPoint: CGPoint(x: hl.midX, y: hl.maxY)
				))
				if pressed {
					g.fill(shape, with: .color(.black.opacity(p.pressedShade)))
				}
			}

			// 3. Rim stroke: dark at the top, fading toward the bottom.
			ctx.stroke(
				shape,
				with: .linearGradient(
					Gradient(stops: p.rim ?? [
						.init(color: p.borderTop, location: 0),
						.init(color: p.borderTop.opacity(0.75), location: 0.55),
						.init(color: p.borderBottom, location: 1)
					]),
					startPoint: CGPoint(x: center.x, y: rect.minY),
					endPoint: CGPoint(x: center.x, y: rect.maxY)
				),
				style: StrokeStyle(lineWidth: rimWidth)
			)
		}
	}
}
