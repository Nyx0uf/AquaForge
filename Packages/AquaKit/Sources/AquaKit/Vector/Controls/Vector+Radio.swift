import SwiftUI

extension Vector {
	/// Vector redraw of `Bitmap.Radio`, sampled from rb_clear_active+off / rb_blue_active+on (18×18).
	public struct Radio: View {
		var isOn: Bool
		var pressed: Bool
		var size: CGFloat

		public init(isOn: Bool, pressed: Bool = false, size: CGFloat = 18) {
			self.isOn = isOn
			self.pressed = pressed
			self.size = size
		}

		public var body: some View {
			Canvas { ctx, canvasSize in
				let s = canvasSize.width / 18
				ctx.scaleBy(x: s, y: s)
				let rect = CGRect(x: 2, y: 1.2, width: 14, height: 14)
				Glass.draw(
					Path(ellipseIn: rect.insetBy(dx: 0.4, dy: 0.4)),
					in: rect,
					palette: isOn ? .blue : .clear,
					pressed: pressed,
					context: &ctx
				)
				if isOn {
					let dot = Path(ellipseIn: CGRect(x: 7, y: 6.2, width: 4, height: 4))
					ctx.fill(dot, with: .color(Color(hex: 0x16293A)))
					// faint bevel on the dot, like the original's lighter rim pixels
					ctx.stroke(dot, with: .color(Color(hex: 0x597D9D, opacity: 0.6)), lineWidth: 0.35)
				}
			}
			.frame(width: size, height: size)
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}
	}
}
