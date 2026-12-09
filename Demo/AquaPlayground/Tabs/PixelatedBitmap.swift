import AquaForge
import SwiftUI

/// An Aqua bitmap scaled with nearest-neighbor sampling, to show what the 1x art looks like magnified.
struct PixelatedBitmap: View {
	let name: String
	/// Width of the artwork, in points; also its height unless `height` is set.
	var size: CGFloat = 18
	/// Height of the artwork, in points, for artwork that is not square.
	var height: CGFloat?
	let scale: CGFloat

	var body: some View {
		Bitmap.image(name)
			.resizable()
			.interpolation(.none)
			.frame(width: size * scale, height: (height ?? size) * scale)
	}
}
