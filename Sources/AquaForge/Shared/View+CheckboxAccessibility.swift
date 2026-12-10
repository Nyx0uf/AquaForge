import SwiftUI

extension View {
	/// Announces a button-based checkbox as a toggle with its on, off or mixed state.
	@_spi(Bitmap) public func checkboxAccessibility(isOn: Bool, isMixed: Bool) -> some View {
		accessibilityAddTraits(.isToggle)
			.accessibilityValue(isMixed ? Text("mixed", bundle: .module) : (isOn ? Text("on", bundle: .module) : Text("off", bundle: .module)))
	}
}
