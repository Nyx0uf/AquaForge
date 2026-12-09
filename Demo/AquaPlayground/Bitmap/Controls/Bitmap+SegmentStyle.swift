import AquaForge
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
		let isSelected: Bool
		@Environment(\.aquaAppearance) private var appearance
		@Environment(\.isEnabled) private var isEnabled
		@Environment(\.controlActiveState) private var activeState

		func makeBody(configuration: Configuration) -> some View {
			let active = activeState != .inactive
			let p = Self.assetPrefix(
				isSelected: isSelected,
				isPressed: configuration.isPressed,
				isEnabled: isEnabled,
				isActive: active,
				appearance: appearance
			)
			// Disabled segments, and selected ones in an inactive window, are untinted: dark text on clear glass.
			let tinted = isSelected && isEnabled && active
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
		///
		/// In an inactive window a selected segment loses its tint and also uses the darker pressed clear slices, at full
		/// opacity, as a checkbox or the default push button does there. There is no inactive segment artwork either.
		static func assetPrefix(isSelected: Bool, isPressed: Bool, isEnabled: Bool, isActive: Bool, appearance: AquaAppearance) -> String {
			guard isEnabled, isActive else {
				return isSelected ? "seg_clear_pressed" : "seg_clear"
			}

			let base = isSelected ? (appearance == .graphite ? "seg_graphite" : "seg_blue") : "seg_clear"
			return isPressed ? "\(base)_pressed" : base
		}
	}
}
