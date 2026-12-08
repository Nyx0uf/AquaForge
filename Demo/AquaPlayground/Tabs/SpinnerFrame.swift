import AquaForge
import SwiftUI

/// One spinner frame in either family: the darkest spoke sits `step` × 30° clockwise from the top.
/// The bitmap frame is spinner.png rotated, as `Bitmap.Spinner` does.
struct SpinnerFrame: View {
	let family: ControlFamily
	let step: Int
	let scale: CGFloat

	var body: some View {
		switch family {
			case .bitmap:
				PixelatedBitmap(name: "spinner", size: 32, scale: scale)
					.rotationEffect(.degrees(Double(step) * 30))

			case .vector:
				Vector.SpinnerGlyph(step: step, size: 32 * scale)
		}
	}
}
