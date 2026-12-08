import AquaKit
import SwiftUI

/// An 18×18 Aqua bitmap scaled with nearest-neighbor sampling, to show what the 1x art looks like magnified.
struct PixelatedBitmap: View {
	let name: String
	let scale: CGFloat

	var body: some View {
		Bitmap.image(name)
			.resizable()
			.interpolation(.none)
			.frame(width: 18 * scale, height: 18 * scale)
	}
}
