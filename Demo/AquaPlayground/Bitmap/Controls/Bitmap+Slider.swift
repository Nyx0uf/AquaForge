@_spi(Bitmap) import AquaForge
import SwiftUI

extension Bitmap {
	/// Horizontal slider drawn from the original bitmaps. `value` stays within `range`.
	///
	/// It has the round blue knob, or with tick marks the pointed knob, whose point faces the ticks above the track.
	struct Slider: View {
		@Binding var value: Double
		/// The values the slider spans, from its left end to its right end.
		let range: ClosedRange<Double>
		/// Distance between allowed values, or `nil` for a continuous slider.
		let step: Double?
		/// Number of tick marks above the track, or `nil` for none.
		let tickMarks: Int?
		@Environment(\.aquaAppearance) private var appearance
		@Environment(\.controlActiveState) private var activeState

		/// - Parameters:
		///   - range: the values from the left end to the right end, 0...1 by default.
		///   - step: distance between allowed values, or `nil` for a continuous slider.
		///   - tickMarks: number of tick marks above the track, spread evenly from one end to the other (1 marks the
		///     middle); they switch to the pointed knob. `nil` or 0 draws none, with the round knob. Ticks do not snap
		///     by themselves: for that, pass the matching `step`, the range divided by `tickMarks - 1`.
		init(value: Binding<Double>, in range: ClosedRange<Double> = 0...1, step: Double? = nil, tickMarks: Int? = nil) {
			self._value = value
			self.range = range
			self.step = step
			self.tickMarks = tickMarks.flatMap { $0 > 0 ? $0 : nil }
		}

		var body: some View {
			SliderFrame(
				value: $value,
				range: range,
				step: step,
				knobSize: tickMarks == nil ? 21 : PointedKnobMetrics.width,
				tickMarks: tickMarks
			) {
				ThreeSlice("slider_track", height: 5)
			} knob: { pressed in
				Bitmap.image(Self.knobAssetName(pressed: pressed, pointed: tickMarks != nil, appearance: appearance))
					.interpolation(.none)
					// In an inactive window the knob loses its tint, as checkboxes do. There is no untinted knob
					// artwork (the pointed knob is blue too), so this is the active knob with its colour removed.
					.saturation(activeState == .inactive ? 0 : 1)
			}
		}

		/// Name of the bundled knob image: the 21×21 round knob, or the 19×22 pointed one.
		///
		/// The Graphite pointed knob is not original artwork: it is the blue one mapped through the brightness-to-colour
		/// curve fitted from the round knob's blue and Graphite images, which keeps the dark slate outline.
		static func knobAssetName(pressed: Bool, pointed: Bool = false, appearance: AquaAppearance = .blue) -> String {
			let tint = appearance == .graphite ? "_graphite" : ""
			if pointed {
				return pressed ? "slider_thumb_south\(tint)_pressed" : "slider_thumb_south\(tint)_Untagged"
			}
			return pressed ? "slider_knob\(tint)_pressed" : "slider_knob\(tint)_active"
		}
	}
}
