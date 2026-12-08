import SwiftUI

/// Layout, drag and keyboard behavior shared by `Bitmap.Slider` and `Vector.Slider`: a track inset by half a
/// knob on each side, and a knob that follows the pointer or the arrow keys.
struct SliderFrame<Track: View, Knob: View>: View {
	@Binding var value: Double
	/// The values the slider spans, from its left end to its right end.
	let range: ClosedRange<Double>
	/// Distance between allowed values, or `nil` for a continuous slider.
	let step: Double?
	/// Width and height of the knob artwork, in points.
	let knobSize: CGFloat
	@ViewBuilder let track: () -> Track
	/// Builds the knob for the current pressed state.
	@ViewBuilder let knob: (_ pressed: Bool) -> Knob
	@State private var dragging = false

	var body: some View {
		GeometryReader { geo in
			let travel = max(geo.size.width - knobSize, 1)
			ZStack(alignment: .leading) {
				track()
					.padding(.horizontal, knobSize / 2 - 2)
				knob(dragging)
					.offset(x: travel * fraction)
			}
			.frame(height: geo.size.height)
			.contentShape(Rectangle())
			.gesture(
				DragGesture(minimumDistance: 0)
					.onChanged { g in
						dragging = true
						value = Self.value(atFraction: (g.location.x - knobSize / 2) / travel, in: range, step: step)
					}
					.onEnded { _ in dragging = false }
			)
		}
		.frame(height: 22)
		.focusable()
		.onKeyPress(keys: [.leftArrow, .downArrow, .rightArrow, .upArrow]) { press in
			let direction: Double = press.key == .leftArrow || press.key == .downArrow ? -1 : 1
			value = Self.value(nudging: value, by: direction, in: range, step: step)
			return .handled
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

	/// The value one arrow-key press away from `value`: one `step`, or a twentieth of the range when continuous.
	static func value(nudging value: Double, by direction: Double, in range: ClosedRange<Double>, step: Double?) -> Double {
		let increment = step ?? (range.upperBound - range.lowerBound) / 20
		return snapped(value + direction * increment, in: range, step: step)
	}

	private static func snapped(_ value: Double, in range: ClosedRange<Double>, step: Double?) -> Double {
		var result = value
		if let step, step > 0 {
			result = range.lowerBound + ((value - range.lowerBound) / step).rounded() * step
			// The last step may overshoot when the range is not a whole number of steps.
			if result > range.upperBound {
				result -= step
			}
		}
		return min(max(result, range.lowerBound), range.upperBound)
	}
}
