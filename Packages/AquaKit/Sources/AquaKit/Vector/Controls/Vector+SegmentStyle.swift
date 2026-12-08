import SwiftUI

extension Vector {
	struct SegmentStyle: ButtonStyle {
		let position: SegmentPosition
		let selected: Bool

		func makeBody(configuration: Configuration) -> some View {
			configuration.label
				.foregroundStyle(selected ? Color.white : Color.black)
				.shadow(color: selected ? .black.opacity(0.35) : .white.opacity(0.7), radius: 0, y: selected ? -1 : 1)
				.padding(.horizontal, 14)
				.offset(y: -1)
				.frame(minWidth: 64)
				.frame(height: 24)
				.background {
					SegmentGlyph(position: position, selected: selected, pressed: configuration.isPressed)
				}
		}
	}
}
