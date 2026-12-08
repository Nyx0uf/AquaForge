import SwiftUI

extension Vector {
	/// Vector redraw of one window button (tl_close / tl_min / tl_zoom, 14×16 design space).
	///
	/// State priority follows the bitmap: pressed, then rollover, then inactive, then the close button's dirty dot.
	public struct TrafficLightGlyph: View {
		var kind: TrafficLightKind
		var pressed: Bool
		var hovering: Bool
		var inactive: Bool
		var dirty: Bool
		var scale: CGFloat

		/// `scale` multiplies the original 14×16-point size. `dirty` only shows on the close button.
		@Environment(\.aquaAppearance) private var appearance

		public init(
			kind: TrafficLightKind,
			pressed: Bool = false,
			hovering: Bool = false,
			inactive: Bool = false,
			dirty: Bool = false,
			scale: CGFloat = 1
		) {
			self.kind = kind
			self.pressed = pressed
			self.hovering = hovering
			self.inactive = inactive
			self.dirty = dirty
			self.scale = scale
		}

		private var grey: Bool {
			inactive && !pressed && !hovering
		}

		public var body: some View {
			Canvas { ctx, canvasSize in
				let s = canvasSize.width / 14
				ctx.scaleBy(x: s, y: s)
				Graphite.apply(to: &ctx, when: appearance == .graphite && !grey, source: .windowButton)
				let palette: TrafficLightPalette = if grey {
					.inactive
				} else if appearance == .graphite {
					// Graphite window buttons are all the same grey: draw the close button's glass for each.
					.close
				} else {
					switch kind {
						case .close:
							.close

						case .minimize:
							.minimize

						case .zoom:
							.zoom
					}
				}
				let showsSymbol = pressed || hovering
				Self.draw(
					palette: palette,
					symbol: showsSymbol ? kind : nil,
					dot: !showsSymbol && !grey && dirty && kind == .close,
					pressed: pressed,
					context: &ctx
				)
			}
			.frame(width: 14 * scale, height: 16 * scale)
			// The inactive artwork is translucent as a whole, shadow included.
			.opacity(grey ? 0.6 : 1)
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}

		static func draw(
			palette p: TrafficLightPalette,
			symbol: TrafficLightKind?,
			dot: Bool,
			pressed: Bool,
			context ctx: inout GraphicsContext
		) {
			let rect = CGRect(x: 0, y: 0, width: 14, height: 14)
			let circle = Path(ellipseIn: rect)
			let center = CGPoint(x: 7, y: 7)

			// 1. Grey shadow peeking out under the bottom edge.
			ctx.drawLayer { layer in
				layer.addFilter(.blur(radius: 0.7))
				layer.translateBy(x: 0, y: 1.35)
				layer.fill(circle, with: .color(p.shadow))
			}

			ctx.drawLayer { g in
				g.clip(to: circle)
				// 2. Body: the saturated base, a narrow white highlight across the top, a glow centred low down.
				g.fill(circle, with: .linearGradient(
					Gradient(stops: p.fill),
					startPoint: CGPoint(x: 7, y: 0),
					endPoint: CGPoint(x: 7, y: 14)
				))
				g.fill(circle, with: .radialGradient(
					Gradient(colors: [p.glow, p.glow.opacity(0)]),
					center: CGPoint(x: 7, y: 11),
					startRadius: 0,
					endRadius: 4.6
				))
				g.drawLayer { shine in
					shine.addFilter(.blur(radius: 0.5))
					let highlight = CGRect(x: 5.1, y: 1.8, width: 3.8, height: 4.4)
					shine.fill(Path(ellipseIn: highlight), with: .linearGradient(
						Gradient(stops: [
							.init(color: .white.opacity(p.highlight), location: 0),
							.init(color: .white.opacity(0.95 * p.highlight), location: 0.15),
							.init(color: .white.opacity(0.54 * p.highlight), location: 0.36),
							.init(color: .white.opacity(0.23 * p.highlight), location: 0.6),
							.init(color: .white.opacity(0), location: 0.88)
						]),
						startPoint: CGPoint(x: 7, y: highlight.minY),
						endPoint: CGPoint(x: 7, y: highlight.maxY)
					))
				}
				// 3. Darkening toward the rim, stretched vertically: the sampled column already fades at the top
				// and bottom, so this mostly shades the sides.
				g.drawLayer { edge in
					edge.translateBy(x: center.x, y: center.y)
					edge.scaleBy(x: 1, y: 1.6)
					edge.fill(Path(CGRect(x: -7, y: -7, width: 14, height: 14)), with: .radialGradient(
						Gradient(stops: [
							.init(color: p.rimSide.opacity(0), location: 0.55),
							.init(color: p.rimSide.opacity(0.6), location: 0.86),
							.init(color: p.rimSide, location: 1)
						]),
						center: .zero,
						startRadius: 0,
						endRadius: 7
					))
				}
				// 4. Symbol or dirty dot.
				if let symbol {
					drawSymbol(symbol, color: p.symbol, context: &g)
				} else if dot {
					g.fill(Path(ellipseIn: CGRect(x: 4, y: 4, width: 6, height: 6)), with: .color(Color(artworkHex: 0x862C27)))
				}
				if pressed {
					g.fill(circle, with: .color(.black.opacity(0.13)))
				}
			}

			// 5. Rim: dark at the top, lighter and greyer at the bottom.
			ctx.stroke(
				Path(ellipseIn: rect.insetBy(dx: 0.5, dy: 0.5)),
				with: .linearGradient(
					Gradient(stops: [
						.init(color: p.rimTop, location: 0),
						.init(color: p.rimSide, location: 0.45),
						.init(color: p.rimBottom, location: 0.8),
						.init(color: p.rimBottom.opacity(0), location: 1)
					]),
					startPoint: CGPoint(x: 7, y: 0),
					endPoint: CGPoint(x: 7, y: 14)
				),
				lineWidth: 1
			)
		}

		private static func drawSymbol(_ kind: TrafficLightKind, color: Color, context ctx: inout GraphicsContext) {
			switch kind {
				case .close:
					var cross = Path()
					cross.move(to: CGPoint(x: 4.1, y: 4.1))
					cross.addLine(to: CGPoint(x: 9.9, y: 9.9))
					cross.move(to: CGPoint(x: 9.9, y: 4.1))
					cross.addLine(to: CGPoint(x: 4.1, y: 9.9))
					ctx.stroke(cross, with: .color(color), lineWidth: 1.5)

				case .minimize:
					ctx.fill(Path(CGRect(x: 3.5, y: 6, width: 7, height: 2)), with: .color(color))

				case .zoom:
					ctx.fill(Path(CGRect(x: 3, y: 6, width: 8, height: 2)), with: .color(color))
					ctx.fill(Path(CGRect(x: 6, y: 3, width: 2, height: 8)), with: .color(color))
			}
		}
	}
}
