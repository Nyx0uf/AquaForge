import AquaForge
import SwiftUI

/// An Aqua bitmap scaled with nearest-neighbor sampling, to show what the 1x art looks like magnified.
struct PixelatedBitmap: View {
	let name: String
	/// Side of the square artwork, in points.
	var size: CGFloat = 18
	let scale: CGFloat

	var body: some View {
		Bitmap.image(name)
			.resizable()
			.interpolation(.none)
			.frame(width: size * scale, height: size * scale)
	}
}
