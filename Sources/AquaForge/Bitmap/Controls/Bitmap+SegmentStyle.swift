import SwiftUI

extension Bitmap {
	struct SegmentStyle: ButtonStyle {
		enum Position {
			case first
			case middle
			case last
			/// The only segment: both end caps.
			case only
		}

		let position: Position
		let selected: Bool
		@Environment(\.aquaAppearance) private var appearance

		func makeBody(configuration: Configuration) -> some View {
			let base = selected ? (appearance == .graphite ? "seg_graphite" : "seg_blue") : "seg_clear"
			let p = configuration.isPressed ? "\(base)_pressed" : base
			return configuration.label
				.foregroundStyle(selected ? Color.white : Color.black)
				.shadow(color: selected ? .black.opacity(0.35) : .white.opacity(0.7), radius: 0, y: selected ? -1 : 1)
				.padding(.horizontal, 14)
				.offset(y: -1)
				.frame(minWidth: 64)
				.background {
					HStack(spacing: 0) {
						if position == .first || position == .only {
							Bitmap.image("\(p)_1").interpolation(.none)
						}
						Bitmap.image("\(p)_2").resizable(resizingMode: .stretch).interpolation(.none)
						if position == .last || position == .only {
							Bitmap.image("\(p)_3").interpolation(.none)
						}
					}
					.frame(height: 24)
				}
				.frame(height: 24)
		}
	}
}
