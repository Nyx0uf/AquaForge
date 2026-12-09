import AquaForge
import SwiftUI

/// Volume slider with its value; it also drives the determinate progress bar. Below it, a slider with tick marks
/// and the pointed knob, a disabled slider, and one in an inactive window.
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
			HStack {
				switch family {
					case .bitmap:
						Bitmap.Slider(value: $model.notch, in: 0...4, step: 1, tickMarks: 5)

					case .vector:
						Vector.Slider(value: $model.notch, in: 0...4, step: 1, tickMarks: 5)
				}
				Text(model.notch, format: .number.precision(.fractionLength(0)))
					.font(.system(size: 11))
					.monospacedDigit()
					.frame(width: 34, alignment: .trailing)
			}
			// The other sliders are as wide as the live one, which leaves room for its value.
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
			Group {
				switch family {
					case .bitmap:
						Bitmap.Slider(value: .constant(0.6))

					case .vector:
						Vector.Slider(value: .constant(0.6))
				}
			}
			.environment(\.controlActiveState, .inactive)
			.allowsHitTesting(false)
			.padding(.trailing, 42)
		}
	}
}
