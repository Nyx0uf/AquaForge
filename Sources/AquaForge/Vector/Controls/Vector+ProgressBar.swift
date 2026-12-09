import SwiftUI

extension Vector {
	/// Vector counterpart of `Bitmap.ProgressBar`, with the same API. `value == nil` shows the animated barber pole.
	public struct ProgressBar: View {
		var value: Double?
		@Environment(\.accessibilityReduceMotion) private var reduceMotion

		/// - Parameter value: the completed fraction, from 0 to 1 (clamped), or `nil` for an indeterminate barber pole.
		public init(value: Double?) {
			self.value = value
		}

		public var body: some View {
			Group {
				if let value {
					ProgressTrack(value: value)
				} else {
					// Same speed and frame rate as the bitmap pole: 40 points per second, one point per frame at 1x.
					// With Reduce Motion the stripes stay still: they alone mark the bar as indeterminate.
					TimelineView(.animation(minimumInterval: 1.0 / 40, paused: reduceMotion)) { ctx in
						let t = ctx.date.timeIntervalSinceReferenceDate
						ProgressTrack(value: nil, phase: CGFloat((t * 40).truncatingRemainder(dividingBy: 34)))
					}
				}
			}
			.frame(height: 18)
			.accessibilityRepresentation {
				if let value {
					ProgressView(value: min(max(value, 0), 1))
				} else {
					ProgressView()
				}
			}
		}
	}
}
