import AquaForge
import SwiftUI

/// Checkboxes in every state: on, off, mixed, disabled and disabled mixed. One drives the close button's dirty dot.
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
					Bitmap.Checkbox(title: "Mixed state", isOn: .constant(false), mixed: true)
					Bitmap.Checkbox(title: "Disabled", isOn: .constant(true)).disabled(true)
					Bitmap.Checkbox(title: "Disabled mixed", isOn: .constant(true), mixed: true).disabled(true)
				}

			case .vector:
				VStack(alignment: .leading, spacing: 4) {
					Vector.Checkbox(title: "Shuffle", isOn: $model.shuffle)
					Vector.Checkbox(title: "Repeat all", isOn: $model.repeatAll)
					Vector.Checkbox(title: "Unsaved changes", isOn: $model.dirty)
					Vector.Checkbox(title: "Mixed state", isOn: .constant(false), mixed: true)
					Vector.Checkbox(title: "Disabled", isOn: .constant(true)).disabled(true)
					Vector.Checkbox(title: "Disabled mixed", isOn: .constant(true), mixed: true).disabled(true)
				}
		}
	}
}
