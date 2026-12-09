import AquaForge
import SwiftUI

/// The bitmap progress bar, 50 points wide, half filled or showing the barber pole, scaled with
/// nearest-neighbor sampling.
struct PixelatedProgressBar: View {
	let barber: Bool
	let scale: CGFloat
	@Environment(\.aquaAppearance) private var appearance

	var body: some View {
		ZStack(alignment: .topLeading) {
			HStack(spacing: 0) {
				PixelatedSlice(name: "prog_track_1", width: 1, height: 18, scale: scale)
				PixelatedSlice(name: "prog_track_2", width: 48, height: 18, scale: scale)
				PixelatedSlice(name: "prog_track_3", width: 1, height: 18, scale: scale)
			}
			Bitmap.image((barber ? "prog_barber" : "prog_fill") + (appearance == .graphite ? "_graphite" : ""))
				.resizable(resizingMode: .tile)
				.interpolation(.none)
				.frame(width: barber ? 48 : 24, height: 18)
				.scaleEffect(scale, anchor: .topLeading)
				.offset(x: scale)
		}
		.frame(width: 50 * scale, height: 18 * scale, alignment: .topLeading)
	}
}
