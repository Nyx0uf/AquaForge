import AquaForge
import SwiftUI

/// Checkboxes in every state: on, off, mixed, disabled, disabled mixed, and checked and mixed in an inactive window. One drives the close button's dirty dot.
struct CheckboxesDemo: View {
	let family: ControlFamily
	@Bindable var model: DemoModel

	var body: some View {
		switch family {
			case .bitmap:
				VStack(alignment: .leading, spacing: 4) {
					Bitmap.Checkbox(title: "Shuffle", isOn: $model.shuffle)
					Bitmap.Checkbox(title: "Repeat all", isOn: $model.repeatAll)
					Bitmap.Checkbox(title: "Unsaved changes", isOn: $model.dirty)
					Bitmap.Checkbox(title: "Mixed state", isOn: .constant(false), isMixed: true)
					Bitmap.Checkbox(title: "Disabled", isOn: .constant(true)).disabled(true)
					Bitmap.Checkbox(title: "Disabled mixed", isOn: .constant(true), isMixed: true).disabled(true)
					// As in a background window: checked and mixed boxes lose their tint.
					HStack(spacing: 12) {
						Bitmap.Checkbox(title: "Inactive", isOn: .constant(true))
						Bitmap.Checkbox(title: "Inactive mixed", isOn: .constant(true), isMixed: true)
					}
					.environment(\.controlActiveState, .inactive)
				}

			case .vector:
				VStack(alignment: .leading, spacing: 4) {
					Aqua.Checkbox(title: "Shuffle", isOn: $model.shuffle)
					Aqua.Checkbox(title: "Repeat all", isOn: $model.repeatAll)
					Aqua.Checkbox(title: "Unsaved changes", isOn: $model.dirty)
					Aqua.Checkbox(title: "Mixed state", isOn: .constant(false), isMixed: true)
					Aqua.Checkbox(title: "Disabled", isOn: .constant(true)).disabled(true)
					Aqua.Checkbox(title: "Disabled mixed", isOn: .constant(true), isMixed: true).disabled(true)
					// As in a background window: checked and mixed boxes lose their tint.
					HStack(spacing: 12) {
						Aqua.Checkbox(title: "Inactive", isOn: .constant(true))
						Aqua.Checkbox(title: "Inactive mixed", isOn: .constant(true), isMixed: true)
					}
					.environment(\.controlActiveState, .inactive)
				}
		}
	}
}
