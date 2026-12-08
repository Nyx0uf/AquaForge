import SwiftUI

extension Vector {
	struct TrafficLightStyle: ButtonStyle {
		let kind: TrafficLightKind
		let hovering: Bool
		let inactive: Bool
		let dirty: Bool

		func makeBody(configuration: Configuration) -> some View {
			TrafficLightGlyph(
				kind: kind,
				pressed: configuration.isPressed,
				hovering: hovering,
				inactive: inactive,
				dirty: dirty
			)
		}
	}
}
