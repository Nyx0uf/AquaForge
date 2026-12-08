import SwiftUI

extension View {
	/// Announces a button-based checkbox as a toggle with its on, off or mixed state.
	func checkboxAccessibility(isOn: Bool, mixed: Bool) -> some View {
		accessibilityAddTraits(.isToggle)
			.accessibilityValue(mixed ? "mixed" : (isOn ? "on" : "off"))
	}
}
