import AquaForge
import SwiftUI

/// Two bitmap segments 20 points wide with their separator, scaled with nearest-neighbor sampling.
/// `secondSelected` picks which of the two is blue.
struct PixelatedSegments: View {
	let secondSelected: Bool
	let scale: CGFloat

	var body: some View {
		let first = secondSelected ? "seg_clear" : "seg_blue"
		let second = secondSelected ? "seg_blue" : "seg_clear"
		HStack(spacing: 0) {
			PixelatedSlice(name: "\(first)_1", width: 14, height: 24, scale: scale)
			PixelatedSlice(name: "\(first)_2", width: 6, height: 24, scale: scale)
			PixelatedSlice(name: "seg_sep", width: 1, height: 24, scale: scale)
			PixelatedSlice(name: "\(second)_2", width: 6, height: 24, scale: scale)
			PixelatedSlice(name: "\(second)_3", width: 14, height: 24, scale: scale)
		}
	}
}
