import SwiftUI

extension Vector {
	/// Vector counterpart of `Bitmap.Slider`, with the same API and layout. `value` stays within `range`.
	public struct Slider: View {
		@Binding var value: Double
		/// The values the slider spans, from its left end to its right end.
		let range: ClosedRange<Double>
		/// Distance between allowed values, or `nil` for a continuous slider.
		let step: Double?
		/// Number of tick marks above the track, or `nil` for none.
		let tickMarks: Int?

		/// - Parameters:
		///   - range: the values from the left end to the right end, 0...1 by default.
		///   - step: distance between allowed values, or `nil` for a continuous slider.
		///   - tickMarks: number of tick marks above the track, spread evenly from one end to the other (1 marks the
		///     middle); they switch to the pointed knob. `nil` or 0 draws none, with the round knob. Ticks do not snap
		///     by themselves: for that, pass the matching `step`, the range divided by `tickMarks - 1`.
		public init(value: Binding<Double>, in range: ClosedRange<Double> = 0...1, step: Double? = nil, tickMarks: Int? = nil) {
			self._value = value
			self.range = range
			self.step = step
			self.tickMarks = tickMarks.flatMap { $0 > 0 ? $0 : nil }
		}

		public var body: some View {
			SliderFrame(
				value: $value,
				range: range,
				step: step,
				knobSize: tickMarks == nil ? 21 : PointedKnobMetrics.width,
				tickMarks: tickMarks
			) {
				SliderTrack()
			} knob: { pressed in
				if tickMarks == nil {
					SliderKnob(pressed: pressed)
				} else {
					PointedSliderKnob(pressed: pressed)
				}
			}
		}
	}
}
