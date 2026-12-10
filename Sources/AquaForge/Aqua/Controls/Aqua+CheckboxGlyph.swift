import SwiftUI

extension Aqua {
	/// Vector redraw of the Aqua checkbox box, sampled from the cb_* bitmaps (18×18 design space).
	/// Unchecked boxes use clear glass, checked and mixed ones blue glass; disabled boxes are flat translucent grey.
	/// In an inactive window checked and mixed boxes lose their tint: clear glass with the same dark mark, as in the
	/// cb_clear checked and mixed artwork.
	public struct CheckboxGlyph: View {
		var isOn: Bool
		var isMixed: Bool
		var isPressed: Bool
		var size: CGFloat
		@Environment(\.isEnabled) private var isEnabled
		@Environment(\.aquaAppearance) private var appearance
		@Environment(\.controlActiveState) private var activeState

		/// - Parameters:
		///   - isOn: draws the checkmark.
		///   - isMixed: draws the dash instead, whatever `isOn` is.
		///   - isPressed: draws the darker pressed glass.
		///   - size: width and height in points, 18 at 1x.
		public init(isOn: Bool, isMixed: Bool = false, isPressed: Bool = false, size: CGFloat = 18) {
			self.isOn = isOn
			self.isMixed = isMixed
			self.isPressed = isPressed
			self.size = size
		}

		public var body: some View {
			Canvas { ctx, canvasSize in
				let s = canvasSize.width / 18
				ctx.scaleBy(x: s, y: s)
				if isEnabled {
					drawEnabled(in: &ctx)
				} else {
					drawDisabled(in: &ctx)
				}
			}
			.frame(width: size, height: size)
			.modifier(DarkArtwork())
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}

		/// The box: 14×14 points at (2, 2), with corners rounded to about 2.5 points outside the rim, and a 1-point rim.
		/// Its bottom rim row is the dark grey line the original draws under the glass.
		private static let box = CGRect(x: 2, y: 2, width: 14, height: 14)
		private static let boxPath = Path(roundedRect: box.insetBy(dx: 0.5, dy: 0.5), cornerRadius: 2)
		private static let rimWidth: CGFloat = 1

		/// Ink of the check mark and mixed dash: translucent black, so the glass shows through as in the
		/// original (darker over the glass's waist, and see-through where the check overshoots the box).
		private static let markColor = Color.black.opacity(0.78)

		/// The glass for an enabled box in the given state and appearance.
		private static func palette(filled: Bool, isPressed: Bool, appearance: AquaAppearance) -> GlassPalette {
			switch (filled, isPressed, appearance) {
				case (false, false, _):
					.checkboxClear

				case (false, true, _):
					.checkboxClearPressed

				case (true, false, .blue):
					.checkboxBlue

				case (true, true, .blue):
					.checkboxBluePressed

				case (true, false, .graphite):
					.checkboxGraphite

				case (true, true, .graphite):
					.checkboxGraphitePressed
			}
		}

		private func drawEnabled(in ctx: inout GraphicsContext) {
			// The cb_clear checked and mixed artwork is the clear glass plus the mark, pixel for pixel, so an inactive
			// box only swaps the glass.
			let filled = (isOn || isMixed) && activeState != .inactive
			Glass.draw(
				Self.boxPath,
				in: Self.box,
				palette: Self.palette(filled: filled, isPressed: isPressed, appearance: appearance),
				// Each state has its own fitted palette, pressed ones included.
				isPressed: false,
				shadow: .crisp,
				rimWidth: Self.rimWidth,
				context: &ctx
			)
			if isMixed {
				drawDash(in: &ctx, color: Self.markColor)
			} else if isOn {
				drawCheck(in: &ctx, color: Self.markColor)
			}
		}

		/// Disabled boxes are flat grey rather than glass: a grey rim around a softly banded grey body, a dark line
		/// under it and a faint shadow, all at half opacity. Greys are sampled from cb_clear_disabled+off, row by row.
		private func drawDisabled(in ctx: inout GraphicsContext) {
			// Opacity on the outer context fades the composited layer, not each fill inside it.
			ctx.opacity = 0.5
			ctx.drawLayer { layer in
				let rim = Path(roundedRect: CGRect(x: 2, y: 2, width: 14, height: 13), cornerRadius: 2)
				layer.fill(rim, with: Self.disabledRimShading)
				let body = Path(roundedRect: CGRect(x: 3, y: 3, width: 12, height: 12), cornerRadius: 1)
				layer.fill(body, with: Self.disabledBodyShading)
				layer.fill(Path(CGRect(x: 2.5, y: 15, width: 13, height: 1)), with: .color(.black.opacity(0.59)))
				layer.fill(Path(CGRect(x: 3, y: 16, width: 12, height: 1)), with: .color(.black.opacity(0.16)))
				let ink = Color(white: 0.09)
				if isMixed {
					drawDash(in: &layer, color: ink)
				} else if isOn {
					drawCheck(in: &layer, color: ink)
				}
			}
		}

		/// Rim greys, darkening from the top edge towards the bottom (y in the 18-point design space).
		private static let disabledRimShading = GraphicsContext.Shading.linearGradient(
			Gradient(stops: [
				.init(color: Color(white: 0.22), location: 0),
				.init(color: Color(white: 0.22), location: 2.5 / 13),
				.init(color: Color(white: 0.34), location: 10.5 / 13),
				.init(color: Color(white: 0.30), location: 1)
			]),
			startPoint: CGPoint(x: 0, y: 2),
			endPoint: CGPoint(x: 0, y: 15)
		)

		/// Body greys, one stop per pixel row: light at the top, a darker band across the middle, light again below
		/// it, and a darker last row.
		private static let disabledBodyShading: GraphicsContext.Shading = {
			let rows: [CGFloat] = [127, 126, 124, 123, 121, 114, 115, 119, 123, 127, 127, 111]
			let stops = rows.enumerated().map { index, value in
				Gradient.Stop(color: Color(white: value / 255), location: (CGFloat(index) + 0.5) / CGFloat(rows.count))
			}
			return .linearGradient(Gradient(stops: stops), startPoint: CGPoint(x: 0, y: 3), endPoint: CGPoint(x: 0, y: 15))
		}()

		/// The check's right arm overshoots the box's top-right corner, as in the original artwork.
		private func drawCheck(in ctx: inout GraphicsContext, color: Color) {
			var check = Path()
			check.move(to: CGPoint(x: 5.1, y: 6.3))
			check.addLine(to: CGPoint(x: 8.9, y: 10.8))
			check.addLine(to: CGPoint(x: 15.8, y: 0.4))
			ctx.stroke(check, with: .color(color), style: StrokeStyle(lineWidth: 2, lineCap: .butt, lineJoin: .miter))
		}

		private func drawDash(in ctx: inout GraphicsContext, color: Color) {
			ctx.fill(Path(CGRect(x: 6, y: 8, width: 6, height: 2)), with: .color(color))
		}
	}
}
