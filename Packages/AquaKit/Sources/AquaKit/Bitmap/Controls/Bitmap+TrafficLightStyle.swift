import SwiftUI
import AppKit

extension Bitmap {
	struct TrafficLightStyle: ButtonStyle {
		let kind: String
		let hovering: Bool
		let inactive: Bool
		let dirty: Bool

		func makeBody(configuration: Configuration) -> some View {
			let state: String
			if configuration.isPressed { state = "pressed" }
			else if hovering { state = "rollover" }
			else if inactive { state = "inactive" }
			else if dirty && kind == "close" { state = "dirty" }
			else { state = "Untagged" }
			return Bitmap.image("tl_\(kind)_\(state)").interpolation(.none)
		}
	}
}
