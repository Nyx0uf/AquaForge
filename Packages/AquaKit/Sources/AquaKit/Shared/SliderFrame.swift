import SwiftUI

/// Layout and drag behavior shared by `Bitmap.Slider` and `Vector.Slider`: a track inset by half a knob
/// on each side, and a knob that follows the pointer. `value` is 0...1.
struct SliderFrame<Track: View, Knob: View>: View {
	@Binding var value: Double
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
					.offset(x: travel * min(max(value, 0), 1))
			}
			.frame(height: geo.size.height)
			.contentShape(Rectangle())
			.gesture(
				DragGesture(minimumDistance: 0)
					.onChanged { g in
						dragging = true
						value = min(max((g.location.x - knobSize / 2) / travel, 0), 1)
					}
					.onEnded { _ in dragging = false }
			)
		}
		.frame(height: 22)
		// VoiceOver sees and adjusts a standard slider; the Aqua artwork is only drawn.
		.accessibilityRepresentation {
			Slider(value: $value, in: 0...1)
		}
	}
}
