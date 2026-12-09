import SwiftUI

extension Bitmap {
	/// Horizontal slider with the round blue knob, drawn from the original bitmaps. `value` stays within `range`.
	public struct Slider: View {
		@Binding var value: Double
		/// The values the slider spans, from its left end to its right end.
		let range: ClosedRange<Double>
		/// Distance between allowed values, or `nil` for a continuous slider.
		let step: Double?
		@Environment(\.aquaAppearance) private var appearance
		@Environment(\.controlActiveState) private var activeState

		/// - Parameters:
		///   - range: the values from the left end to the right end, 0...1 by default.
		///   - step: distance between allowed values, or `nil` for a continuous slider.
		public init(value: Binding<Double>, in range: ClosedRange<Double> = 0...1, step: Double? = nil) {
			self._value = value
			self.range = range
			self.step = step
		}

		public var body: some View {
			SliderFrame(value: $value, range: range, step: step, knobSize: 21) {
				ThreeSlice("slider_track", height: 5)
			} knob: { pressed in
				Bitmap.image(Self.knobAssetName(pressed: pressed, appearance: appearance))
					.interpolation(.none)
					// In an inactive window the knob loses its tint, as checkboxes do. There is no untinted knob
					// artwork (the pointed knob is blue too), so this is the active knob with its colour removed.
					.saturation(activeState == .inactive ? 0 : 1)
			}
		}

		/// Name of the bundled 21×21 knob image.
		public static func knobAssetName(pressed: Bool, appearance: AquaAppearance = .blue) -> String {
			let tint = appearance == .graphite ? "_graphite" : ""
			return pressed ? "slider_knob\(tint)_pressed" : "slider_knob\(tint)_active"
		}
	}
}
