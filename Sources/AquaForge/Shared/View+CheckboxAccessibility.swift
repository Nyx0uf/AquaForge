import SwiftUI

extension View {
	/// Announces a button-based checkbox as a toggle with its on, off or mixed state.
	@_spi(Bitmap) public func checkboxAccessibility(isOn: Bool, mixed: Bool) -> some View {
		accessibilityAddTraits(.isToggle)
			.accessibilityValue(mixed ? Text("mixed", bundle: .module) : (isOn ? Text("on", bundle: .module) : Text("off", bundle: .module)))
	}
}
