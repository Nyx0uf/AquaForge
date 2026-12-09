@_spi(Bitmap) import AquaForge
import SwiftUI

extension Bitmap {
	/// Draws the push button's artwork and label for `PushButtonStyle`, which wraps it to add the default button's
	/// Return shortcut.
	struct PushButtonFaceStyle: ButtonStyle {
		let isDefault: Bool
		@Environment(\.isEnabled) private var isEnabled

		func makeBody(configuration: Configuration) -> some View {
			PushButtonBody(
				label: configuration.label,
				pressed: configuration.isPressed,
				isDefault: isDefault,
				enabled: isEnabled
			)
		}
	}
}
