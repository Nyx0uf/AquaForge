import AquaKit
import SwiftUI

/// The window body: one section per control.
struct DemoContent: View {
	@Bindable var model: DemoModel

	var body: some View {
		VStack(alignment: .leading, spacing: 18) {
			DemoSection("Push Buttons") {
				HStack(spacing: 4) {
					Button("Cancel") {}.buttonStyle(Bitmap.PushButtonStyle())
					Button("Disabled") {}.buttonStyle(Bitmap.PushButtonStyle()).disabled(true)
					Spacer()
					Button("OK") { model.busy.toggle() }
						.buttonStyle(Bitmap.PushButtonStyle(isDefault: true))
						.keyboardShortcut(.defaultAction)
				}
			}

			HStack(alignment: .top, spacing: 30) {
				DemoSection("Checkboxes") {
					VStack(alignment: .leading, spacing: 4) {
						Bitmap.Checkbox(title: "Shuffle", isOn: $model.shuffle)
						Bitmap.Checkbox(title: "Repeat all", isOn: $model.repeatAll)
						Bitmap.Checkbox(title: "Unsaved changes (dirty close)", isOn: $model.dirty)
						Bitmap.Checkbox(title: "Mixed state", isOn: .constant(false), mixed: true)
						Bitmap.Checkbox(title: "Disabled", isOn: .constant(true)).disabled(true)
					}
				}
				DemoSection("Radio (bitmap)") {
					Bitmap.RadioGroup(options: ["Small", "Medium", "Large"], selection: $model.radio)
				}
				DemoSection("Radio (vector)") {
					Vector.RadioGroup(options: ["Small", "Medium", "Large"], selection: $model.radio)
				}
			}

			DemoSection("Slider") {
				HStack {
					Text("Volume").font(.system(size: 13))
					Bitmap.Slider(value: $model.volume)
					Text(model.volume, format: .percent.precision(.fractionLength(0)))
						.font(.system(size: 11))
						.monospacedDigit()
						.frame(width: 34, alignment: .trailing)
				}
			}

			DemoSection("Progress") {
				VStack(alignment: .leading, spacing: 10) {
					Bitmap.ProgressBar(value: model.volume)
					HStack(spacing: 12) {
						Bitmap.ProgressBar(value: model.busy ? nil : 1)
						if model.busy {
							Bitmap.Spinner()
						}
					}
					.frame(height: 32)
				}
			}

			DemoSection("Retina test: radio, 1x and 4x") {
				RadioComparison()
			}

			Spacer(minLength: 0)
		}
		.padding(20)
		.overlay(alignment: .bottomTrailing) {
			Bitmap.ResizeGrip().padding(1)
		}
	}
}
