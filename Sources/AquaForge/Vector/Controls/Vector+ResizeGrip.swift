import SwiftUI

extension Vector {
	/// Vector counterpart of `Bitmap.ResizeGrip` (resize_grip, 15×15 design space): a white square with a light
	/// top and left edge and three diagonal grooves, each a dark pixel staircase between a light and a lighter one.
	/// The grooves are drawn as whole design pixels, so they stay as crisp as the original at any scale.
	public struct ResizeGrip: View {
		var size: CGFloat
		/// Whether to draw the white square with its light top and left edge, or only the grooves.
		var showsBackground: Bool

		/// - Parameters:
		///   - size: side of the square, 15 points at 1x like the bitmap.
		///   - showsBackground: `false` draws only the grooves, so the grip sits on the window's own background.
		public init(size: CGFloat = 15, showsBackground: Bool = true) {
			self.size = size
			self.showsBackground = showsBackground
		}

		/// Groove colours by position along the staircase, sampled from resize_grip: light, dark, lighter. The fourth
		/// diagonal of each period is the white background.
		private static let grooveInk: [UInt32?] = [0xDADADA, 0x878787, 0xE9E9E9, nil]

		public var body: some View {
			Canvas { ctx, canvasSize in
				let s = canvasSize.width / 15
				ctx.scaleBy(x: s, y: s)
				if showsBackground {
					ctx.fill(Path(CGRect(x: 0, y: 0, width: 15, height: 15)), with: .color(.white))
					let edge = GraphicsContext.Shading.color(Color(artworkHex: 0xE0E0E0))
					ctx.fill(Path(CGRect(x: 0, y: 0, width: 15, height: 1)), with: edge)
					ctx.fill(Path(CGRect(x: 0, y: 1, width: 1, height: 14)), with: edge)
				}

				// The grooves are pixel staircases, drawn square by square as in the original: along x + y = 16, 20 and
				// 24 a light pixel, then a dark one, then a lighter one, inside rows and columns 1…13.
				for y in 1...13 {
					for x in 1...13 {
						let step = x + y - 16
						guard (0...10).contains(step), let hex = Self.grooveInk[step % 4] else {
							continue
						}

						ctx.fill(Path(CGRect(x: x, y: y, width: 1, height: 1)), with: .color(Color(artworkHex: hex)))
					}
				}
			}
			.frame(width: size, height: size)
			.modifier(DarkArtwork())
			// Decorative: window chrome with nothing to announce.
			.accessibilityHidden(true)
		}
	}
}
