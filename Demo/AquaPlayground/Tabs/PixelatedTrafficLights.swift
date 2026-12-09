import AquaForge
import SwiftUI

/// The three bitmap window buttons, at rest or showing their rollover symbols, scaled with
/// nearest-neighbor sampling.
struct PixelatedTrafficLights: View {
	let hovering: Bool
	let scale: CGFloat
	@Environment(\.aquaAppearance) private var appearance

	var body: some View {
		let state = hovering ? "rollover" : "Untagged"
		let tint = appearance == .graphite ? "graphite_" : ""
		HStack(spacing: 7 * scale) {
			PixelatedSlice(name: "tl_\(tint)close_\(state)", width: 14, height: 16, scale: scale)
			PixelatedSlice(name: "tl_\(tint)min_\(state)", width: 14, height: 16, scale: scale)
			PixelatedSlice(name: "tl_\(tint)zoom_\(state)", width: 14, height: 16, scale: scale)
		}
	}
}
