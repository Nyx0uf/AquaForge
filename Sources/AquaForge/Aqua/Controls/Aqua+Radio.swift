import SwiftUI

extension Aqua {
	/// The Aqua radio button glyph, sampled from rb_clear_active+off / rb_blue_active+on (18×18).
	public struct Radio: View {
		var isOn: Bool
		var isPressed: Bool
		var size: CGFloat
		@Environment(\.aquaAppearance) private var appearance
		@Environment(\.isEnabled) private var isEnabled

		/// Draws the glyph only; `RadioGroup` adds the titles and selection.
		/// - Parameters:
		///   - isOn: shows the selected dot.
		///   - isPressed: shows the darker pressed state.
		///   - size: width and height in points; the 18-point design is scaled to fit.
		public init(isOn: Bool, isPressed: Bool = false, size: CGFloat = 18) {
			self.isOn = isOn
			self.isPressed = isPressed
			self.size = size
		}

		/// Ink of the selection dot. Plain hex, darkened to land on the artwork's 14293A on screen;
		/// the artwork initializer overshoots this dark.
		private static let dotColor = Color(hex: 0x14202D)

		/// The glass for the current state and appearance.
		private var palette: GlassPalette {
			switch (isOn, isPressed, appearance) {
				case (false, false, _):
					.clear

				case (false, true, _):
					.clearPressed

				case (true, false, .blue):
					.blue

				case (true, true, .blue):
					.bluePressed

				case (true, false, .graphite):
					.radioGraphite

				case (true, true, .graphite):
					.radioGraphitePressed
			}
		}

		public var body: some View {
			Canvas { ctx, canvasSize in
				let s = canvasSize.width / 18
				ctx.scaleBy(x: s, y: s)
				guard isEnabled else {
					drawDisabled(in: &ctx)
					return
				}

				// Half a point taller than wide: the original's glass runs one row lower than its rim suggests.
				let rect = CGRect(x: 2, y: 1, width: 14, height: 14.5)
				Glass.draw(
					Path(ellipseIn: rect.insetBy(dx: 0.5, dy: 0.5)),
					in: rect,
					palette: palette,
					// Each state has its own fitted palette, pressed ones included.
					isPressed: false,
					shadow: .radio,
					rimWidth: 1,
					context: &ctx
				)
				if isOn {
					// The dot fills a 4×4 pixel block, its antialiased corners lighter, as in the original.
					ctx.fill(Path(ellipseIn: CGRect(x: 7, y: 6, width: 4, height: 4)), with: .color(Self.dotColor))
				}
			}
			.frame(width: size, height: size)
			.modifier(DarkArtwork())
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}

		/// Disabled radios are flat grey rather than glass: a grey rim around a softly banded grey body, over a dark
		/// shadow that shows as a line under the bottom edge, all at half opacity. Greys are sampled from
		/// rb_clear_disabled+off, row by row.
		private func drawDisabled(in ctx: inout GraphicsContext) {
			// Opacity on the outer context fades the composited layer, not each fill inside it.
			ctx.opacity = 0.5
			ctx.drawLayer { layer in
				layer.drawLayer { shadow in
					shadow.addFilter(.blur(radius: Self.disabledShadowBlur))
					shadow.fill(Path(ellipseIn: Self.disabledShadowRect), with: .color(.black.opacity(Self.disabledShadowOpacity)))
				}
				layer.fill(Path(ellipseIn: Self.disabledRimRect), with: Self.disabledRimShading)
				layer.fill(Path(ellipseIn: Self.disabledBodyRect), with: Self.disabledBodyShading)
				if isOn {
					layer.fill(Path(ellipseIn: CGRect(x: 7, y: 6, width: 4, height: 4)), with: .color(Color(white: 0.08)))
				}
			}
		}

		private static let disabledShadowRect = CGRect(x: 2, y: 2, width: 14, height: 14)
		private static let disabledShadowBlur: CGFloat = 0.6
		private static let disabledShadowOpacity: Double = 0.75
		private static let disabledRimRect = CGRect(x: 2, y: 1, width: 14, height: 14)
		private static let disabledBodyRect = CGRect(x: 3, y: 2, width: 12, height: 13)

		/// Rim greys, darkest at the top and lighter towards the sides (y in the 18-point design space).
		private static let disabledRimShading = GraphicsContext.Shading.linearGradient(
			Gradient(stops: [
				.init(color: Color(white: 0.15), location: 0),
				.init(color: Color(white: 0.30), location: 0.5),
				.init(color: Color(white: 0.25), location: 1)
			]),
			startPoint: CGPoint(x: 0, y: 1),
			endPoint: CGPoint(x: 0, y: 15)
		)

		/// Body greys, one stop per pixel row: light at the top, a darker band across the middle, light again below.
		private static let disabledBodyShading: GraphicsContext.Shading = {
			let rows: [CGFloat] = [126, 127, 125, 121, 117, 113, 115, 119, 123, 127, 127, 126, 115]
			let stops = rows.enumerated().map { index, value in
				Gradient.Stop(color: Color(white: value / 255), location: (CGFloat(index) + 0.5) / CGFloat(rows.count))
			}
			return .linearGradient(Gradient(stops: stops), startPoint: CGPoint(x: 0, y: 2), endPoint: CGPoint(x: 0, y: 15))
		}()
	}
}
