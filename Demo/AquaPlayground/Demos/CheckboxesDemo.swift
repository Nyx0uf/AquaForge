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
					Bitmap.Checkbox(title: "Mixed state", isOn: .constant(false), mixed: true)
					Bitmap.Checkbox(title: "Disabled", isOn: .constant(true)).disabled(true)
					Bitmap.Checkbox(title: "Disabled mixed", isOn: .constant(true), mixed: true).disabled(true)
					// As in a background window: checked and mixed boxes lose their tint.
					HStack(spacing: 12) {
						Bitmap.Checkbox(title: "Inactive", isOn: .constant(true))
						Bitmap.Checkbox(title: "Inactive mixed", isOn: .constant(true), mixed: true)
					}
					.environment(\.controlActiveState, .inactive)
				}

			case .vector:
				VStack(alignment: .leading, spacing: 4) {
					Vector.Checkbox(title: "Shuffle", isOn: $model.shuffle)
					Vector.Checkbox(title: "Repeat all", isOn: $model.repeatAll)
					Vector.Checkbox(title: "Unsaved changes", isOn: $model.dirty)
					Vector.Checkbox(title: "Mixed state", isOn: .constant(false), mixed: true)
					Vector.Checkbox(title: "Disabled", isOn: .constant(true)).disabled(true)
					Vector.Checkbox(title: "Disabled mixed", isOn: .constant(true), mixed: true).disabled(true)
					// As in a background window: checked and mixed boxes lose their tint.
					HStack(spacing: 12) {
						Vector.Checkbox(title: "Inactive", isOn: .constant(true))
						Vector.Checkbox(title: "Inactive mixed", isOn: .constant(true), mixed: true)
					}
					.environment(\.controlActiveState, .inactive)
				}
		}
	}
}
