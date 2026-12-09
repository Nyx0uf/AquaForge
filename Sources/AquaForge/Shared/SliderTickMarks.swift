import SwiftUI

/// The tick marks above a slider's track, one under each position the knob's point can mark.
///
/// There is no tick artwork: each tick is a 1-point grey line on the display's pixel grid, like the pointed knob, so it
/// stays crisp and under the knob's point.
/// Ticks sit on the window, so they lighten in a dark window, like checkbox titles.
struct SliderTickMarks: View {
	/// Number of ticks: 1 marks the middle, more are spread evenly from one end of the travel to the other.
	let count: Int
	/// Distance the knob travels, in points.
	let travel: CGFloat
	@Environment(\.colorScheme) private var colorScheme
	@Environment(\.displayScale) private var displayScale

	var body: some View {
		Canvas { ctx, _ in
			let ink = GraphicsContext.Shading.color(Color(white: colorScheme == .dark ? 0.62 : 0.4))
			// At most one tick per point of travel: more would only overlap, and a huge count would stall drawing.
			let shown = min(max(count, 0), Int(travel) + 1)
			for index in 0..<shown {
				let fraction = shown == 1 ? 0.5 : CGFloat(index) / CGFloat(shown - 1)
				let x = PointedKnobMetrics.pixelAligned(travel * fraction, displayScale: displayScale) + PointedKnobMetrics.tipX
				ctx.fill(Path(CGRect(x: x, y: 0, width: 1, height: PointedKnobMetrics.tickLength)), with: ink)
			}
		}
		.frame(height: PointedKnobMetrics.tickLength)
		.accessibilityHidden(true)
	}
}
