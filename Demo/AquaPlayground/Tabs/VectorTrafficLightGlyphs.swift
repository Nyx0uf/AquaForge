import AquaForge
import SwiftUI

/// The three vector window buttons laid out like `PixelatedTrafficLights`.
struct VectorTrafficLightGlyphs: View {
	let hovering: Bool
	let scale: CGFloat

	var body: some View {
		HStack(spacing: 7 * scale) {
			Aqua.TrafficLightGlyph(kind: .close, isHovering: hovering, size: 14 * scale)
			Aqua.TrafficLightGlyph(kind: .minimize, isHovering: hovering, size: 14 * scale)
			Aqua.TrafficLightGlyph(kind: .zoom, isHovering: hovering, size: 14 * scale)
		}
	}
}
