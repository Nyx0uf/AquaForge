import AquaKit
import SwiftUI

/// One 32-point-tall slice of three-slice Aqua artwork, scaled with nearest-neighbor sampling.
struct PixelatedSlice: View {
	let name: String
	/// Width of the slice at 1x, in points.
	let width: CGFloat
	let scale: CGFloat

	var body: some View {
		Bitmap.image(name)
			.resizable()
			.interpolation(.none)
			.frame(width: width * scale, height: 32 * scale)
	}
}
