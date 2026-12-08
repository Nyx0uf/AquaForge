import SwiftUI

extension Vector {
	/// Vector counterpart of `Bitmap.Spinner`: the 12-step spinner, advancing one spoke 12 times a second (3 with Reduce Motion).
	public struct Spinner: View {
		var size: CGFloat
		@Environment(\.accessibilityReduceMotion) private var reduceMotion

		/// - Parameter size: side of the square, 32 points at 1x like the bitmap.
		public init(size: CGFloat = 32) {
			self.size = size
		}

		public var body: some View {
			// With Reduce Motion it advances three spokes a second instead of twelve: slower, but still showing
			// that work is going on, which a frozen spinner would not.
			let stepsPerSecond: Double = reduceMotion ? 3 : 12
			TimelineView(.periodic(from: .now, by: 1 / stepsPerSecond)) { ctx in
				SpinnerGlyph(step: Int(ctx.date.timeIntervalSinceReferenceDate * stepsPerSecond) % 12, size: size)
			}
			.frame(width: size, height: size)
			.accessibilityRepresentation {
				ProgressView()
			}
		}
	}
}
