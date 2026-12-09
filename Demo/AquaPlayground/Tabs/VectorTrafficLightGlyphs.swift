import AquaForge
import SwiftUI

/// The three vector window buttons laid out like `PixelatedTrafficLights`.
struct VectorTrafficLightGlyphs: View {
	let hovering: Bool
	let scale: CGFloat

	var body: some View {
		HStack(spacing: 7 * scale) {
			Vector.TrafficLightGlyph(kind: .close, hovering: hovering, size: 14 * scale)
			Vector.TrafficLightGlyph(kind: .minimize, hovering: hovering, size: 14 * scale)
			Vector.TrafficLightGlyph(kind: .zoom, hovering: hovering, size: 14 * scale)
		}
	}
}
