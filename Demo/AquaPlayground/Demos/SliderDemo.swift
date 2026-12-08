import AquaForge
import SwiftUI

/// Volume slider with its value; it also drives the determinate progress bar.
struct SliderDemo: View {
	let family: ControlFamily
	@Bindable var model: DemoModel

	var body: some View {
		HStack {
			switch family {
				case .bitmap:
					Bitmap.Slider(value: $model.volume)

				case .vector:
					Vector.Slider(value: $model.volume)
			}
			Text(model.volume, format: .percent.precision(.fractionLength(0)))
				.font(.system(size: 11))
				.monospacedDigit()
				.frame(width: 34, alignment: .trailing)
		}
	}
}
