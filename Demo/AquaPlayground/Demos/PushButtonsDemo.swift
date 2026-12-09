import AquaForge
import SwiftUI

/// Normal, disabled and pulsing default push buttons. OK toggles the busy indicators, and Return presses it.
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
				}

			case .vector:
				HStack(spacing: 4) {
					Button("Cancel") {}.buttonStyle(Aqua.PushButtonStyle())
					Button("Disabled") {}.buttonStyle(Aqua.PushButtonStyle()).disabled(true)
					Button("OK") { model.busy.toggle() }
						.buttonStyle(Aqua.PushButtonStyle(isDefault: true))
				}
		}
	}
}
