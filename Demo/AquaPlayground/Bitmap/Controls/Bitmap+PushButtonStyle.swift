@_spi(Bitmap) import AquaForge
import SwiftUI

extension Bitmap {
	/// Aqua push button. `isDefault` gives the pulsing blue default button.
	struct PushButtonStyle: PrimitiveButtonStyle {
		var isDefault: Bool

		/// - Parameter isDefault: draws the pulsing default button and makes Return trigger it (`.defaultAction`).
		init(isDefault: Bool = false) {
			self.isDefault = isDefault
		}

		/// Prefix of the three-slice artwork (`<prefix>_1`, `_2`, `_3`) for a state, without the pulse.
		static func assetPrefix(
			isDefault: Bool = false,
			pressed: Bool = false,
			isEnabled: Bool = true,
			appearance: AquaAppearance = .blue
		) -> String {
			let tint = appearance == .graphite ? "graphite" : "blue"
			if !isEnabled {
				return "push_clear_disabled"
			}
			if pressed {
				return "push_\(tint)_pressed"
			}
			return isDefault ? "push_\(tint)_Untagged" : "push_clear_Untagged"
		}

		/// A primitive style, so the default button can carry its own Return shortcut: a `ButtonStyle` is drawn inside
		/// the button, where a shortcut no longer applies. Regular buttons get no shortcut, so one set by the caller stays.
		func makeBody(configuration: Configuration) -> some View {
			if isDefault {
				Button(action: configuration.trigger) { configuration.label }
					.buttonStyle(PushButtonFaceStyle(isDefault: true))
					.keyboardShortcut(.defaultAction)
			} else {
				Button(action: configuration.trigger) { configuration.label }
					.buttonStyle(PushButtonFaceStyle(isDefault: false))
			}
		}
	}
}
