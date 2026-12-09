@_spi(Bitmap) import AquaForge
import SwiftUI

extension Bitmap {
	struct TrafficLightStyle: ButtonStyle {
		let kind: String
		let hovering: Bool
		let inactive: Bool
		let dirty: Bool
		@Environment(\.aquaAppearance) private var appearance

		func makeBody(configuration: Configuration) -> some View {
			let state = if configuration.isPressed {
				"pressed"
			} else if hovering {
				"rollover"
			} else if inactive {
				"inactive"
			} else if dirty, kind == "close" {
				"dirty"
			} else {
				"Untagged"
			}
			let prefix = appearance == .graphite ? "tl_graphite" : "tl"
			return Bitmap.image("\(prefix)_\(kind)_\(state)").interpolation(.none)
		}
	}
}
