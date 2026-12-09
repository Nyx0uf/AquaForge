import SwiftUI

/// The tick marks above a slider's track, one under each position the knob's point can mark.
///
/// There is no tick artwork: each tick is a 1-point grey line, placed on whole points so it stays crisp at 1x.
/// Ticks sit on the window, so they lighten in a dark window, like checkbox titles.
struct SliderTickMarks: View {
	/// Number of ticks: 1 marks the middle, more are spread evenly from one end of the travel to the other.
	let count: Int
	/// Distance the knob travels, in points.
	let travel: CGFloat
	@Environment(\.colorScheme) private var colorScheme

	var body: some View {
		Canvas { ctx, _ in
			let ink = GraphicsContext.Shading.color(Color(white: colorScheme == .dark ? 0.62 : 0.4))
			for index in 0..<count {
				let fraction = count == 1 ? 0.5 : CGFloat(index) / CGFloat(count - 1)
				let x = (travel * fraction).rounded() + PointedKnobMetrics.tipX
				ctx.fill(Path(CGRect(x: x, y: 0, width: 1, height: PointedKnobMetrics.tickLength)), with: ink)
			}
		}
		.frame(height: PointedKnobMetrics.tickLength)
		.accessibilityHidden(true)
	}
}
