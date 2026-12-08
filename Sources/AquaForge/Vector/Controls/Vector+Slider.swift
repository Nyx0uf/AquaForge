import SwiftUI

extension Vector {
	/// Vector counterpart of `Bitmap.Slider`, with the same API and layout. `value` is 0...1.
	public struct Slider: View {
		@Binding var value: Double

		public init(value: Binding<Double>) {
			self._value = value
		}

		public var body: some View {
			SliderFrame(value: $value, knobSize: 21) {
				SliderTrack()
			} knob: { pressed in
				SliderKnob(pressed: pressed)
			}
		}
	}
}
