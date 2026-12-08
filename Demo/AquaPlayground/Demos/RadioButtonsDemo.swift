import AquaForge
import SwiftUI

/// A three-option radio group; both families share the selection.
struct RadioButtonsDemo: View {
	let family: ControlFamily
	@Bindable var model: DemoModel

	private let options = ["Small", "Medium", "Large"]

	var body: some View {
		switch family {
			case .bitmap:
				Bitmap.RadioGroup(options: options, selection: $model.radio)

			case .vector:
				Vector.RadioGroup(options: options, selection: $model.radio)
		}
	}
}
