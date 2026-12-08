import AquaForge
import SwiftUI

/// Two vector segments 20 points wide with their separator, matching `PixelatedSegments`.
struct VectorSegments: View {
	let secondSelected: Bool
	let scale: CGFloat

	var body: some View {
		HStack(spacing: 0) {
			Vector.SegmentGlyph(position: .first, selected: !secondSelected)
				.frame(width: 20 * scale)
			Vector.SegmentSeparator()
				.frame(width: scale)
			Vector.SegmentGlyph(position: .last, selected: secondSelected)
				.frame(width: 20 * scale)
		}
		.frame(height: 24 * scale)
	}
}
