import AquaForge
import SwiftUI

/// The bitmap search field artwork, 60 points wide with its magnifying glass and, when `showsCancel`,
/// its clear button, scaled with nearest-neighbor sampling.
struct PixelatedSearchField: View {
	let showsCancel: Bool
	let scale: CGFloat

	var body: some View {
		ZStack(alignment: .topLeading) {
			HStack(spacing: 0) {
				PixelatedSlice(name: "search_bezel_1", width: 12, height: 22, scale: scale)
				PixelatedSlice(name: "search_bezel_2", width: 36, height: 22, scale: scale)
				PixelatedSlice(name: "search_bezel_3", width: 12, height: 22, scale: scale)
			}
			Bitmap.image("search_glass")
				.resizable()
				.interpolation(.none)
				.frame(width: 21 * scale, height: 15 * scale)
				.offset(x: 4 * scale, y: 3 * scale)
			if showsCancel {
				Bitmap.image("search_cancel")
					.resizable()
					.interpolation(.none)
					.frame(width: 15 * scale, height: 15 * scale)
					.offset(x: 40 * scale, y: 3 * scale)
			}
		}
	}
}
