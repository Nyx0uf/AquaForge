import AquaForge
import SwiftUI

/// One slice of three-slice Aqua artwork, scaled with nearest-neighbor sampling.
struct PixelatedSlice: View {
	let name: String
	/// Width of the slice at 1x, in points.
	let width: CGFloat
	/// Height of the slice at 1x, in points.
	var height: CGFloat = 32
	let scale: CGFloat

	var body: some View {
		Bitmap.image(name)
			.resizable()
			.interpolation(.none)
			.frame(width: width * scale, height: height * scale)
	}
}
