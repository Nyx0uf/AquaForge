import SwiftUI

extension Vector {
	/// Vector counterpart of `Bitmap.Slider`, with the same API and layout. `value` stays within `range`.
	public struct Slider: View {
		@Binding var value: Double
		/// The values the slider spans, from its left end to its right end.
		let range: ClosedRange<Double>
		/// Distance between allowed values, or `nil` for a continuous slider.
		let step: Double?

		/// - Parameters:
		///   - range: the values from the left end to the right end, 0...1 by default.
		///   - step: distance between allowed values, and how far an arrow key moves the knob; `nil` for a
		///     continuous slider, whose arrow keys move a twentieth of the range.
		public init(value: Binding<Double>, in range: ClosedRange<Double> = 0...1, step: Double? = nil) {
			self._value = value
			self.range = range
			self.step = step
		}

		public var body: some View {
			SliderFrame(value: $value, range: range, step: step, knobSize: 21) {
				SliderTrack()
			} knob: { pressed in
				SliderKnob(pressed: pressed)
			}
		}
	}
}
