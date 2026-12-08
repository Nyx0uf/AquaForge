import SwiftUI

extension Bitmap {
	/// Horizontal slider with the round blue knob. `value` is 0...1.
	public struct Slider: View {
		@Binding var value: Double
		@State private var dragging = false
		private let knob: CGFloat = 21

		public init(value: Binding<Double>) {
			self._value = value
		}

		public var body: some View {
			GeometryReader { geo in
				let travel = geo.size.width - knob
				ZStack(alignment: .leading) {
					ThreeSlice("slider_track", height: 5)
						.padding(.horizontal, knob / 2 - 2)
					Bitmap.image(dragging ? "slider_knob_pressed" : "slider_knob_active")
						.interpolation(.none)
						.offset(x: travel * value)
				}
				.frame(height: geo.size.height)
				.contentShape(Rectangle())
				.gesture(
					DragGesture(minimumDistance: 0)
						.onChanged { g in
							dragging = true
							value = min(max((g.location.x - knob / 2) / travel, 0), 1)
						}
						.onEnded { _ in dragging = false }
				)
			}
			.frame(height: 22)
		}
	}
}
