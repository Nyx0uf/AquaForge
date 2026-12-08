import SwiftUI

extension Vector {
	/// Vector counterpart of `Bitmap.PushButtonStyle`, with the same API. `isDefault` gives the pulsing blue default button.
	public struct PushButtonStyle: ButtonStyle {
		var isDefault: Bool
		@Environment(\.isEnabled) private var isEnabled

		public init(isDefault: Bool = false) {
			self.isDefault = isDefault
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
