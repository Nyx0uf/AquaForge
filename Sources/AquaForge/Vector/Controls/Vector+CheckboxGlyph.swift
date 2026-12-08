import SwiftUI

extension Vector {
	/// Vector redraw of the Aqua checkbox box, sampled from the cb_* bitmaps (18×18 design space).
	/// Unchecked boxes use clear glass, checked and mixed ones blue glass; disabled boxes are greyed clear glass.
	public struct CheckboxGlyph: View {
		var isOn: Bool
		var mixed: Bool
		var pressed: Bool
		var size: CGFloat
		@Environment(\.isEnabled) private var isEnabled
		@Environment(\.aquaAppearance) private var appearance

		public init(isOn: Bool, mixed: Bool = false, pressed: Bool = false, size: CGFloat = 18) {
			self.isOn = isOn
			self.mixed = mixed
			self.pressed = pressed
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
		private static func palette(filled: Bool, pressed: Bool, appearance: AquaAppearance) -> GlassPalette {
			switch (filled, pressed, appearance) {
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
			let filled = isOn || mixed
			Glass.draw(
				Self.boxPath,
				in: Self.box,
				palette: Self.palette(filled: filled, pressed: pressed, appearance: appearance),
				// Each state has its own fitted palette, pressed ones included.
				pressed: false,
				shadow: .crisp,
				rimWidth: Self.rimWidth,
				context: &ctx
			)
			if mixed {
				drawDash(in: &ctx, color: Self.markColor)
			} else if isOn {
				drawCheck(in: &ctx, color: Self.markColor)
			}
		}

		/// Disabled boxes are the clear glass, darkened and at half opacity, with a grey mark.
		private func drawDisabled(in ctx: inout GraphicsContext) {
			ctx.drawLayer { layer in
				layer.opacity = 0.5
				Glass.draw(
					Self.boxPath,
					in: Self.box,
					palette: .checkboxClear,
					pressed: false,
					shadow: .crisp,
					rimWidth: Self.rimWidth,
					context: &layer
				)
				layer.drawLayer { tint in
					tint.clip(to: Self.boxPath)
					tint.blendMode = .multiply
					tint.fill(Self.boxPath, with: .color(Color(white: 0.57)))
				}
				let gray = Color(white: 0.12)
				if mixed {
					drawDash(in: &layer, color: gray)
				} else if isOn {
					drawCheck(in: &layer, color: gray)
				}
			}
		}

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
