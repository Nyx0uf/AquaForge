import SwiftUI

/// The slider's groove from its three 5-point-tall slices (3, 1 and 3 points wide), magnified with
/// nearest-neighbor sampling and stretched to `width`.
struct PixelatedSliderTrack: View {
	/// Width of the whole track at 1x, in points.
	let width: CGFloat
	let scale: CGFloat

	var body: some View {
		HStack(spacing: 0) {
			PixelatedSlice(name: "slider_track_1", width: 3, height: 5, scale: scale)
			PixelatedSlice(name: "slider_track_2", width: width - 6, height: 5, scale: scale)
			PixelatedSlice(name: "slider_track_3", width: 3, height: 5, scale: scale)
		}
	}
}
