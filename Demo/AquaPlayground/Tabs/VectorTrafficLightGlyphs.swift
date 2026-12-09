import AquaForge
import SwiftUI

/// The three vector window buttons laid out like `PixelatedTrafficLights`.
struct VectorTrafficLightGlyphs: View {
	let hovering: Bool
	let scale: CGFloat

	var body: some View {
		HStack(spacing: 7 * scale) {
			Aqua.TrafficLightGlyph(kind: .close, hovering: hovering, size: 14 * scale)
			Aqua.TrafficLightGlyph(kind: .minimize, hovering: hovering, size: 14 * scale)
			Aqua.TrafficLightGlyph(kind: .zoom, hovering: hovering, size: 14 * scale)
		}
	}
}
