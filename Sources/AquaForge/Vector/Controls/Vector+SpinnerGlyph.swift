import SwiftUI

extension Vector {
	/// Vector redraw of one frame of the spinner (spinner.png, 32×32 design space): 12 spokes fading anticlockwise
	/// from the darkest one, near-black in a light window and light grey in a dark one.
	public struct SpinnerGlyph: View {
		var step: Int
		var size: CGFloat

		/// Opacity of each spoke, darkest first, going anticlockwise: sampled from spinner.png (1, 0.871, 0.749…)
		/// and raised 5%, since translucent spokes drawn in SwiftUI come out that much lighter on screen.
		nonisolated static let opacities: [Double] = [1, 0.915, 0.786, 0.671, 0.555, 0.474, 0.387, 0.326, 0.264, 0.231, 0.197, 0.177]

		/// Spoke colour: the artwork's near-black grey (1F211F), darkened to look the same on screen.
		nonisolated static let ink = Color(hex: 0x171917)
		/// Spoke colour in a dark window, where the spinner sits on the window like a checkbox title and turns light
		/// as the title does. Aqua had no dark spinner; this one is invented.
		nonisolated static let darkInk = Color(white: 0.9)

		@Environment(\.colorScheme) private var colorScheme

		/// - Parameters:
		///   - step: animation frame, 0…11; the darkest spoke sits `step` × 30° clockwise from the top.
		///   - size: side of the square, 32 points at 1x.
		public init(step: Int = 0, size: CGFloat = 32) {
			self.step = step
			self.size = size
		}

		public var body: some View {
			let ink = colorScheme == .dark ? Self.darkInk : Self.ink
			Canvas { ctx, canvasSize in
				let s = canvasSize.width / 32
				ctx.scaleBy(x: s, y: s)
				ctx.translateBy(x: 16, y: 16)
				// Bar with softened corners from radius 7.5 to 15.85, 2.7 wide like most spokes in spinner.png, whose
				// spokes at 90°, 180° and 270° snap to about 2.3.
				let spoke = Path(roundedRect: CGRect(x: -1.35, y: -15.85, width: 2.7, height: 8.35), cornerRadius: 0.9)
				for position in 0..<12 {
					let fade = ((step - position) % 12 + 12) % 12
					var layer = ctx
					layer.rotate(by: .degrees(Double(position) * 30))
					layer.fill(spoke, with: .color(ink.opacity(Self.opacities[fade])))
				}
			}
			.frame(width: size, height: size)
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}
	}
}
