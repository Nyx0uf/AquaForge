import AquaForge
import SwiftUI

/// Two bitmap segments 20 points wide with their separator, scaled with nearest-neighbor sampling.
/// `secondSelected` picks which of the two is tinted, blue or Graphite.
struct PixelatedSegments: View {
	let secondSelected: Bool
	let scale: CGFloat
	@Environment(\.aquaAppearance) private var appearance

	var body: some View {
		let tinted = appearance == .graphite ? "seg_graphite" : "seg_blue"
		let first = secondSelected ? "seg_clear" : tinted
		let second = secondSelected ? tinted : "seg_clear"
		HStack(spacing: 0) {
			PixelatedSlice(name: "\(first)_1", width: 14, height: 24, scale: scale)
			PixelatedSlice(name: "\(first)_2", width: 6, height: 24, scale: scale)
			PixelatedSlice(name: "seg_sep", width: 1, height: 24, scale: scale)
			PixelatedSlice(name: "\(second)_2", width: 6, height: 24, scale: scale)
			PixelatedSlice(name: "\(second)_3", width: 14, height: 24, scale: scale)
		}
	}
}
