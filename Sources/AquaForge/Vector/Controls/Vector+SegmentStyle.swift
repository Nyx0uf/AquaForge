import SwiftUI

extension Vector {
	struct SegmentStyle: ButtonStyle {
		let position: SegmentPosition
		let selected: Bool
		@Environment(\.isEnabled) private var isEnabled

		func makeBody(configuration: Configuration) -> some View {
			// Disabled segments are untinted, like every disabled Aqua control: dark text on clear glass at half
			// opacity, with a selected segment drawn as the darker pressed clear glass so the selection still shows.
			let tinted = selected && isEnabled
			return configuration.label
				.foregroundStyle(tinted ? Color.white : Color.black.opacity(isEnabled ? 1 : 0.35))
				.shadow(color: tinted ? .black.opacity(0.35) : .white.opacity(0.7), radius: 0, y: tinted ? -1 : 1)
				.padding(.horizontal, 14)
				.offset(y: -1)
				.frame(minWidth: 64)
				.frame(height: 24)
				.background {
					if isEnabled {
						SegmentGlyph(position: position, selected: selected, pressed: configuration.isPressed)
					} else {
						SegmentGlyph(position: position, selected: false, pressed: selected).opacity(0.5)
					}
				}
		}
	}
}
