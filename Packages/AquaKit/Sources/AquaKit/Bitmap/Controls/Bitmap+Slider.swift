import SwiftUI

extension Bitmap {
	/// Horizontal slider with the round blue knob, drawn from the original bitmaps. `value` is 0...1.
	public struct Slider: View {
		@Binding var value: Double

		public init(value: Binding<Double>) {
			self._value = value
		}

		public var body: some View {
			SliderFrame(value: $value, knobSize: 21) {
				ThreeSlice("slider_track", height: 5)
			} knob: { pressed in
				Bitmap.image(Self.knobAssetName(pressed: pressed)).interpolation(.none)
			}
		}

		/// Name of the bundled 21×21 knob image.
		public static func knobAssetName(pressed: Bool) -> String {
			pressed ? "slider_knob_pressed" : "slider_knob_active"
		}
	}
}
