import SwiftUI

extension PrimitiveButtonStyle where Self == Aqua.PushButtonStyle {
	/// The Aqua push button: `.buttonStyle(.aqua)`.
	public static var aqua: Self {
		Aqua.PushButtonStyle()
	}

	/// The Aqua push button; `isDefault` gives the pulsing blue default button, which Return presses:
	/// `.buttonStyle(.aqua(isDefault: true))`.
	public static func aqua(isDefault: Bool) -> Self {
		Aqua.PushButtonStyle(isDefault: isDefault)
	}
}
