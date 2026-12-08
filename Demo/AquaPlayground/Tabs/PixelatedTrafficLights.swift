import AquaForge
import SwiftUI

/// The three bitmap window buttons, at rest or showing their rollover symbols, scaled with
/// nearest-neighbor sampling.
struct PixelatedTrafficLights: View {
	let hovering: Bool
	let scale: CGFloat

	var body: some View {
		let state = hovering ? "rollover" : "Untagged"
		HStack(spacing: 7 * scale) {
			PixelatedSlice(name: "tl_close_\(state)", width: 14, height: 16, scale: scale)
			PixelatedSlice(name: "tl_min_\(state)", width: 14, height: 16, scale: scale)
			PixelatedSlice(name: "tl_zoom_\(state)", width: 14, height: 16, scale: scale)
		}
	}
}
