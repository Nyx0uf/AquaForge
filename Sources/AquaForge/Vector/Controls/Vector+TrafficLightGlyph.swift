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
		/// Width in points; the height follows the 14×16 design.
		var size: CGFloat

		@Environment(\.aquaAppearance) private var appearance

		/// `dirty` only shows on the close button.
		/// - Parameter size: width in points, 14 at 1x; the height follows the 14×16 design.
		public init(
			kind: TrafficLightKind,
			pressed: Bool = false,
			hovering: Bool = false,
			inactive: Bool = false,
			dirty: Bool = false,
			size: CGFloat = 14
		) {
			self.kind = kind
			self.pressed = pressed
			self.hovering = hovering
			self.inactive = inactive
			self.dirty = dirty
			self.size = size
		}

		/// `scale` multiplies the original 14×16-point size. `dirty` only shows on the close button.
		@available(*, deprecated, message: "Use init(kind:pressed:hovering:inactive:dirty:size:), with size = 14 × scale.")
		public init(
			kind: TrafficLightKind,
			pressed: Bool = false,
			hovering: Bool = false,
			inactive: Bool = false,
			dirty: Bool = false,
			scale: CGFloat
		) {
			self.init(kind: kind, pressed: pressed, hovering: hovering, inactive: inactive, dirty: dirty, size: 14 * scale)
		}

		private var grey: Bool {
			inactive && !pressed && !hovering
		}

		public var body: some View {
			Canvas { ctx, canvasSize in
				let s = canvasSize.width / 14
				ctx.scaleBy(x: s, y: s)
				let showsSymbol = pressed || hovering
				Self.draw(
					palette: palette,
					symbol: showsSymbol ? kind : nil,
					dot: !showsSymbol && !grey && dirty && kind == .close,
					context: &ctx
				)
			}
			.frame(width: size, height: size * 16 / 14)
			// The inactive artwork is translucent as a whole, shadow included.
			.opacity(grey ? 0.6 : 1)
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}

		/// Each state of each button has its own palette, fitted to its artwork: pressed and rollover are not
		/// derived from the resting colours, and Graphite is not derived from blue.
		private var palette: TrafficLightPalette {
			// Unsaved changes darken the whole close button, not just its centre.
			if dirty, kind == .close, !pressed, !hovering, !grey {
				return appearance == .graphite ? .graphiteCloseDirty : .closeDirty
			}

			let states: (normal: TrafficLightPalette, rollover: TrafficLightPalette, pressed: TrafficLightPalette, inactive: TrafficLightPalette) = switch (appearance, kind) {
				case (.blue, .close):
					(.close, .closeRollover, .closePressed, .inactiveClose)

				case (.blue, .minimize):
					(.minimize, .minimizeRollover, .minimizePressed, .inactiveMinimize)

				case (.blue, .zoom):
					(.zoom, .zoomRollover, .zoomPressed, .inactiveZoom)

				case (.graphite, .close):
					(.graphiteClose, .graphiteCloseRollover, .graphiteClosePressed, .graphiteInactiveClose)

				case (.graphite, .minimize):
					(.graphiteMinimize, .graphiteMinimizeRollover, .graphiteMinimizePressed, .graphiteInactiveMinimize)

				case (.graphite, .zoom):
					(.graphiteZoom, .graphiteZoomRollover, .graphiteZoomPressed, .graphiteInactiveZoom)
			}
			return grey ? states.inactive : pressed ? states.pressed : hovering ? states.rollover : states.normal
		}

		static func draw(
			palette p: TrafficLightPalette,
			symbol: TrafficLightKind?,
			dot: Bool,
			context ctx: inout GraphicsContext
		) {
			let rect = CGRect(x: 0.15, y: 0.15, width: 13.7, height: 13.7)
			let circle = Path(ellipseIn: rect)
			let center = CGPoint(x: 7, y: 7)

			// 1. Grey shadow peeking out under the bottom edge.
			ctx.drawLayer { layer in
				layer.addFilter(.blur(radius: 0.55))
				layer.translateBy(x: 0, y: 1.57)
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
					let highlight = CGRect(x: 5.1, y: 1.9, width: 3.95, height: 3.95)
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
					g.fill(Path(ellipseIn: CGRect(x: 4, y: 4, width: 6, height: 6)), with: .color(p.dot))
				}
				// 5. Rim: dark at the top, lighter and greyer at the bottom. Drawn inside the clipped layer, so the
				// outer edge is anti-aliased once rather than by both the body and the stroke.
				g.stroke(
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
					ctx.fill(Path(CGRect(x: 3.2, y: 6, width: 7.6, height: 2)), with: .color(color))
					// The artwork's bar casts a soft shadow on the row below it.
					ctx.fill(Path(CGRect(x: 3.2, y: 8, width: 7.6, height: 1)), with: .color(.black.opacity(0.2)))

				case .zoom:
					ctx.fill(Path(CGRect(x: 3, y: 6, width: 8, height: 2)), with: .color(color))
					ctx.fill(Path(CGRect(x: 6, y: 3, width: 2, height: 8)), with: .color(color))
			}
		}
	}
}
