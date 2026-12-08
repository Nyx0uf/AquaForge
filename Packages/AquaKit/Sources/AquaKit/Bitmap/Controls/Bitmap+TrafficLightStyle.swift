import SwiftUI
import AppKit

extension Bitmap {
	struct TrafficLightStyle: ButtonStyle {
		let kind: String
		let hovering: Bool
		let inactive: Bool
		let dirty: Bool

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
			return Bitmap.image("tl_\(kind)_\(state)").interpolation(.none)
		}
	}
}
