import SwiftUI

extension Vector {
	/// Vector counterpart of `Bitmap.ResizeGrip` (resize_grip, 15×15 design space): a white square with a light
	/// top and left edge and three diagonal grooves, each a dark line between a light and a lighter one.
	public struct ResizeGrip: View {
		var size: CGFloat

		/// - Parameter size: side of the square, 15 points at 1x like the bitmap.
		public init(size: CGFloat = 15) {
			self.size = size
		}

		public var body: some View {
			Canvas { ctx, canvasSize in
				let s = canvasSize.width / 15
				ctx.scaleBy(x: s, y: s)
				ctx.fill(Path(CGRect(x: 0, y: 0, width: 15, height: 15)), with: .color(.white))
				let edge = GraphicsContext.Shading.color(Color(artworkHex: 0xE0E0E0))
				ctx.fill(Path(CGRect(x: 0, y: 0, width: 15, height: 1)), with: edge)
				ctx.fill(Path(CGRect(x: 0, y: 1, width: 1, height: 14)), with: edge)

				// Grooves run along x + y = 18, 22 and 26; the artwork keeps them inside rows and columns 1…13. A
				// diagonal line spreads over two pixels where the artwork's sits in one, so the dark line is drawn
				// darker than its sampled 989898 to look as strong.
				ctx.clip(to: Path(CGRect(x: 1, y: 1, width: 13, height: 13)))
				let lines: [(offset: CGFloat, hex: UInt32)] = [(-1, 0xE1E1E1), (1, 0xEDEDED), (0, 0x7C7C7C)]
				for groove: CGFloat in [18, 22, 26] {
					for line in lines {
						let sum = groove + line.offset
						var path = Path()
						path.move(to: CGPoint(x: sum, y: 0))
						path.addLine(to: CGPoint(x: 0, y: sum))
						ctx.stroke(path, with: .color(Color(artworkHex: line.hex)), lineWidth: 1)
					}
				}
			}
			.frame(width: size, height: size)
			// Decorative: window chrome with nothing to announce.
			.accessibilityHidden(true)
		}
	}
}
