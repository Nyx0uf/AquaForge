import AquaKit
import SwiftUI

/// Volume slider with its value; it also drives the determinate progress bar.
struct SliderDemo: View {
	let family: ControlFamily
	@Bindable var model: DemoModel

	var body: some View {
		switch family {
			case .bitmap:
				HStack {
					Bitmap.Slider(value: $model.volume)
					Text(model.volume, format: .percent.precision(.fractionLength(0)))
						.font(.system(size: 11))
						.monospacedDigit()
						.frame(width: 34, alignment: .trailing)
				}

			case .vector:
				NotVectorizedYet()
		}
	}
}
