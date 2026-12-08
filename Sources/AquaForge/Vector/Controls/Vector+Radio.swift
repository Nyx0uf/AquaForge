import SwiftUI

extension Vector {
	/// Vector redraw of `Bitmap.Radio`, sampled from rb_clear_active+off / rb_blue_active+on (18×18).
	public struct Radio: View {
		var isOn: Bool
		var pressed: Bool
		var size: CGFloat
		@Environment(\.aquaAppearance) private var appearance

		public init(isOn: Bool, pressed: Bool = false, size: CGFloat = 18) {
			self.isOn = isOn
			self.pressed = pressed
			self.size = size
		}

		/// Ink of the selection dot. Plain hex, darkened to land on the artwork's 14293A on screen;
		/// the artwork initializer overshoots this dark.
		private static let dotColor = Color(hex: 0x14202D)

		public var body: some View {
			Canvas { ctx, canvasSize in
				let s = canvasSize.width / 18
				ctx.scaleBy(x: s, y: s)
				Graphite.apply(to: &ctx, when: appearance == .graphite && isOn)
				// Half a point taller than wide: the original's glass runs one row lower than its rim suggests.
				let rect = CGRect(x: 2, y: 1, width: 14, height: 14.5)
				Glass.draw(
					Path(ellipseIn: rect.insetBy(dx: 0.5, dy: 0.5)),
					in: rect,
					palette: isOn ? .blue : .clear,
					pressed: pressed,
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
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}
	}
}
