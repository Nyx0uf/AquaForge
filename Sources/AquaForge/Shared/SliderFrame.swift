import SwiftUI

/// Layout and drag behavior shared by `Aqua.Slider` and the demo's `Bitmap.Slider`: a track inset by half a knob on
/// each side, and a knob that follows the pointer.
///
/// Without tick marks the round knob and the track are centred in 22 points. With tick marks the pointed knob is
/// laid out from `PointedKnobMetrics`, with the ticks above the track.
@_spi(Bitmap) public struct SliderFrame<Track: View, Knob: View>: View {
	@Binding var value: Double
	/// The values the slider spans, from its left end to its right end.
	let range: ClosedRange<Double>
	/// Distance between allowed values, or `nil` for a continuous slider.
	let step: Double?
	/// Width of the knob artwork, in points.
	let knobSize: CGFloat
	/// Number of tick marks above the track, or `nil` for none, with the round knob.
	let tickMarks: Int?
	@ViewBuilder let track: () -> Track
	/// Builds the knob for the current pressed state.
	@ViewBuilder let knob: (_ isPressed: Bool) -> Knob
	/// Called with `true` when a drag starts and `false` when it ends or is cancelled.
	let onEditingChanged: (Bool) -> Void
	/// Whether a drag is in progress; resets on its own when the drag ends or is cancelled.
	@GestureState private var dragging = false
	@Environment(\.isEnabled) private var isEnabled
	@Environment(\.displayScale) private var displayScale

	@_spi(Bitmap) public init(
		value: Binding<Double>,
		range: ClosedRange<Double>,
		step: Double?,
		knobSize: CGFloat,
		tickMarks: Int?,
		onEditingChanged: @escaping (Bool) -> Void = { _ in },
		@ViewBuilder track: @escaping () -> Track,
		@ViewBuilder knob: @escaping (_ isPressed: Bool) -> Knob
	) {
		_value = value
		self.range = range
		self.step = step
		self.knobSize = knobSize
		self.tickMarks = tickMarks
		self.onEditingChanged = onEditingChanged
		self.track = track
		self.knob = knob
	}

	@_spi(Bitmap) public var body: some View {
		GeometryReader { geo in
			let travel = max(geo.size.width - knobSize, 1)
			ZStack(alignment: tickMarks == nil ? .leading : .topLeading) {
				if let tickMarks {
					SliderTickMarks(count: tickMarks, travel: travel)
				}
				track()
					.padding(.horizontal, knobSize / 2 - 2)
					.offset(y: tickMarks == nil ? 0 : PointedKnobMetrics.trackTop)
				// With tick marks the knob snaps to the pixel grid as the ticks do, so its point stays on its tick.
				knob(dragging)
					.offset(
						x: tickMarks == nil ? travel * fraction : PointedKnobMetrics.pixelAligned(travel * fraction, displayScale: displayScale),
						y: tickMarks == nil ? 0 : PointedKnobMetrics.knobTop
					)
			}
			// There is no disabled slider artwork. Disabled Aqua artwork is the untinted artwork at half opacity
			// (checkboxes, radios, push buttons); there is no untinted round knob, so the knob keeps its tint.
			.opacity(isEnabled ? 1 : 0.5)
			.frame(height: geo.size.height)
			.contentShape(Rectangle())
			.gesture(
				DragGesture(minimumDistance: 0)
					.updating($dragging) { _, dragging, _ in dragging = true }
					.onChanged { g in
						value = Self.value(atFraction: (g.location.x - knobSize / 2) / travel, in: range, step: step)
					}
			)
		}
		.frame(height: tickMarks == nil ? 22 : PointedKnobMetrics.frameHeight)
		// `dragging` resets when the drag ends and when it is cancelled, so editing always ends.
		.onChange(of: dragging) { _, editing in
			onEditingChanged(editing)
		}
		// VoiceOver sees and adjusts a standard slider; the Aqua artwork is only drawn.
		.accessibilityRepresentation {
			if let step {
				Slider(value: $value, in: range, step: step)
			} else {
				Slider(value: $value, in: range)
			}
		}
	}

	/// Position of the knob along its travel, 0 at the left end and 1 at the right end.
	private var fraction: Double {
		let span = range.upperBound - range.lowerBound
		guard span > 0 else {
			return 0
		}

		return (min(max(value, range.lowerBound), range.upperBound) - range.lowerBound) / span
	}

	/// The value at `fraction` (0...1) of the range, snapped to `step` and kept inside the range.
	static func value(atFraction fraction: Double, in range: ClosedRange<Double>, step: Double?) -> Double {
		let raw = range.lowerBound + min(max(fraction, 0), 1) * (range.upperBound - range.lowerBound)
		return snapped(raw, in: range, step: step)
	}

	private static func snapped(_ value: Double, in range: ClosedRange<Double>, step: Double?) -> Double {
		var result = value
		if let step, step > 0 {
			result = range.lowerBound + ((value - range.lowerBound) / step).rounded() * step
			// The last step may overshoot when the range is not a whole number of steps. Floating-point error can
			// also put an exact last step a hair above the bound (3 × 0.1 > 0.3): that is not an overshoot, and the
			// clamp below absorbs it.
			if result - range.upperBound > step * 1e-9 {
				result -= step
			}
		}
		return min(max(result, range.lowerBound), range.upperBound)
	}
}
