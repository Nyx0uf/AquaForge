import AquaForge
import SwiftUI

/// A three-option radio group, then a disabled group showing a selected and an unselected radio.
/// Both families share the selection.
struct RadioButtonsDemo: View {
	let family: ControlFamily
	@Bindable var model: DemoModel

	private let options = ["Small", "Medium", "Large"]
	private let disabledOptions = ["Disabled on", "Disabled off"]

	var body: some View {
		switch family {
			case .bitmap:
				VStack(alignment: .leading, spacing: 4) {
					Bitmap.RadioGroup(options: options, selection: $model.radio)
					Bitmap.RadioGroup(options: disabledOptions, selection: .constant(0)).disabled(true)
				}

			case .vector:
				VStack(alignment: .leading, spacing: 4) {
					Vector.RadioGroup(options: options, selection: $model.radio)
					Vector.RadioGroup(options: disabledOptions, selection: .constant(0)).disabled(true)
				}
		}
	}
}
