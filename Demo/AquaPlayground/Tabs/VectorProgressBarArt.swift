import AquaForge
import SwiftUI

/// The vector progress bar laid out like `PixelatedProgressBar`: 50 points wide, half filled or
/// showing the barber pole (not animated).
struct VectorProgressBarArt: View {
	let barber: Bool
	let scale: CGFloat

	var body: some View {
		Vector.ProgressTrack(value: barber ? nil : 0.5)
			.frame(width: 50 * scale, height: 18 * scale)
	}
}
