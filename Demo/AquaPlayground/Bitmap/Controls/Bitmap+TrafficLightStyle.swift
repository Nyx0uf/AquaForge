import AquaForge
import SwiftUI

extension Bitmap {
	struct TrafficLightStyle: ButtonStyle {
		let kind: String
		let isHovering: Bool
		let isInactive: Bool
		let isDirty: Bool
		@Environment(\.aquaAppearance) private var appearance

		func makeBody(configuration: Configuration) -> some View {
			let state = if configuration.isPressed {
				"pressed"
			} else if isHovering {
				"rollover"
			} else if isInactive {
				"inactive"
			} else if isDirty, kind == "close" {
				"dirty"
			} else {
				"Untagged"
			}
			let prefix = appearance == .graphite ? "tl_graphite" : "tl"
			return Bitmap.image("\(prefix)_\(kind)_\(state)").interpolation(.none)
		}
	}
}
