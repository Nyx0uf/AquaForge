import AquaForge
import SwiftUI

/// Normal, disabled and pulsing default push buttons. OK toggles the busy indicators.
struct PushButtonsDemo: View {
	let family: ControlFamily
	@Bindable var model: DemoModel

	var body: some View {
		switch family {
			case .bitmap:
				HStack(spacing: 4) {
					Button("Cancel") {}.buttonStyle(Bitmap.PushButtonStyle())
					Button("Disabled") {}.buttonStyle(Bitmap.PushButtonStyle()).disabled(true)
					Button("OK") { model.busy.toggle() }
						.buttonStyle(Bitmap.PushButtonStyle(isDefault: true))
						.keyboardShortcut(.defaultAction)
				}

			case .vector:
				HStack(spacing: 4) {
					Button("Cancel") {}.buttonStyle(Vector.PushButtonStyle())
					Button("Disabled") {}.buttonStyle(Vector.PushButtonStyle()).disabled(true)
					Button("OK") { model.busy.toggle() }
						.buttonStyle(Vector.PushButtonStyle(isDefault: true))
						.keyboardShortcut(.defaultAction)
				}
		}
	}
}
