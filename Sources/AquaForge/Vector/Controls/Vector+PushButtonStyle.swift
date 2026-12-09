import SwiftUI

extension Vector {
	/// Vector counterpart of `Bitmap.PushButtonStyle`, with the same API. `isDefault` gives the pulsing blue default button.
	public struct PushButtonStyle: PrimitiveButtonStyle {
		var isDefault: Bool

		/// - Parameter isDefault: draws the pulsing default button and makes Return trigger it (`.defaultAction`).
		public init(isDefault: Bool = false) {
			self.isDefault = isDefault
		}

		/// A primitive style, so the default button can carry its own Return shortcut: a `ButtonStyle` is drawn inside
		/// the button, where a shortcut no longer applies. Regular buttons get no shortcut, so one set by the caller stays.
		public func makeBody(configuration: Configuration) -> some View {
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
