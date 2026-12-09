import AquaForge
import SwiftUI

/// Two vector segments 20 points wide with their separator, matching `PixelatedSegments`.
struct VectorSegments: View {
	let secondSelected: Bool
	let scale: CGFloat

	var body: some View {
		HStack(spacing: 0) {
			Aqua.SegmentGlyph(position: .first, isSelected: !secondSelected)
				.frame(width: 20 * scale)
			Aqua.SegmentSeparator()
				.frame(width: scale)
			Aqua.SegmentGlyph(position: .last, isSelected: secondSelected)
				.frame(width: 20 * scale)
		}
		.frame(height: 24 * scale)
	}
}
