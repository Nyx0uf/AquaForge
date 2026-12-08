import SwiftUI

extension Bitmap {
	/// Aqua push button. `isDefault` gives the pulsing blue default button.
	public struct PushButtonStyle: ButtonStyle {
		var isDefault: Bool
		@Environment(\.isEnabled) private var isEnabled

		public init(isDefault: Bool = false) {
			self.isDefault = isDefault
		}

		/// Prefix of the three-slice artwork (`<prefix>_1`, `_2`, `_3`) for a state, without the pulse.
		public static func assetPrefix(isDefault: Bool = false, pressed: Bool = false, isEnabled: Bool = true) -> String {
			if !isEnabled {
				return "push_clear_disabled"
			}
			if pressed {
				return "push_blue_pressed"
			}
			return isDefault ? "push_blue_Untagged" : "push_clear_Untagged"
		}

		public func makeBody(configuration: Configuration) -> some View {
			PushButtonBody(
				label: configuration.label,
				pressed: configuration.isPressed,
				isDefault: isDefault,
				enabled: isEnabled
			)
		}
	}
}
