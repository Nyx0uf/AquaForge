@_spi(Bitmap) import AquaForge
import SwiftUI

extension Bitmap {
	/// 12-step rotating spinner.
	struct Spinner: View {
		@Environment(\.accessibilityReduceMotion) private var reduceMotion

		init() {}

		var body: some View {
			// With Reduce Motion it advances three spokes a second instead of twelve: slower, but still showing
			// that work is going on, which a frozen spinner would not.
			let stepsPerSecond: Double = reduceMotion ? 3 : 12
			TimelineView(.periodic(from: .now, by: 1 / stepsPerSecond)) { ctx in
				let step = Int(ctx.date.timeIntervalSinceReferenceDate * stepsPerSecond) % 12
				Bitmap.image("spinner").interpolation(.none).rotationEffect(.degrees(Double(step) * 30))
			}
			.frame(width: 32, height: 32)
			.accessibilityRepresentation {
				ProgressView()
			}
		}
	}
}
