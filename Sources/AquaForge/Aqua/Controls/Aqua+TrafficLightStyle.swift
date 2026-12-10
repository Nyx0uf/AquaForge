import SwiftUI

extension Aqua {
	struct TrafficLightStyle: ButtonStyle {
		let kind: TrafficLightKind
		let isHovering: Bool
		let isInactive: Bool
		let isDirty: Bool

		func makeBody(configuration: Configuration) -> some View {
			TrafficLightGlyph(
				kind: kind,
				isPressed: configuration.isPressed,
				isHovering: isHovering,
				isInactive: isInactive,
				isDirty: isDirty
			)
		}
	}
}
