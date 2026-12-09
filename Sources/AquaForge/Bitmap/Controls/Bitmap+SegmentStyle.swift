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
		@Environment(\.isEnabled) private var isEnabled

		func makeBody(configuration: Configuration) -> some View {
			let p = Self.assetPrefix(selected: selected, pressed: configuration.isPressed, isEnabled: isEnabled, appearance: appearance)
			// Disabled segments are untinted, like every disabled Aqua control: dark text on clear glass.
			let tinted = selected && isEnabled
			return configuration.label
				.foregroundStyle(tinted ? Color.white : Color.black.opacity(isEnabled ? 1 : 0.35))
				.shadow(color: tinted ? .black.opacity(0.35) : .white.opacity(0.7), radius: 0, y: tinted ? -1 : 1)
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
					.opacity(isEnabled ? 1 : 0.5)
				}
				.frame(height: 24)
		}

		/// Prefix of the three slice images for a segment state.
		///
		/// There is no disabled segment artwork. Disabled Aqua artwork is the clear artwork at half opacity (checkboxes,
		/// radios, push buttons), so a disabled segment uses the clear slices, which `makeBody` draws at half opacity;
		/// a disabled selected segment uses the darker pressed clear slices, so the selection still shows.
		static func assetPrefix(selected: Bool, pressed: Bool, isEnabled: Bool, appearance: AquaAppearance) -> String {
			guard isEnabled else {
				return selected ? "seg_clear_pressed" : "seg_clear"
			}

			let base = selected ? (appearance == .graphite ? "seg_graphite" : "seg_blue") : "seg_clear"
			return pressed ? "\(base)_pressed" : base
		}
	}
}
