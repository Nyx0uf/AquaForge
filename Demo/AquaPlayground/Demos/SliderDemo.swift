import AquaForge
import SwiftUI

/// Volume slider with its value; it also drives the determinate progress bar. Below it, a disabled slider.
struct SliderDemo: View {
	let family: ControlFamily
	@Bindable var model: DemoModel

	var body: some View {
		VStack(alignment: .leading, spacing: 8) {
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
			// The disabled slider is as wide as the live one, which leaves room for its value.
			Group {
				switch family {
					case .bitmap:
						Bitmap.Slider(value: .constant(0.3))

					case .vector:
						Vector.Slider(value: .constant(0.3))
				}
			}
			.disabled(true)
			.padding(.trailing, 42)
		}
	}
}
