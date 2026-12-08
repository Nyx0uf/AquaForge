import SwiftUI

extension Vector {
	/// Vector counterpart of `Bitmap.ProgressBar`, with the same API. `value == nil` shows the animated barber pole.
	public struct ProgressBar: View {
		var value: Double?

		public init(value: Double?) {
			self.value = value
		}

		public var body: some View {
			Group {
				if let value {
					ProgressTrack(value: value)
				} else {
					// Same speed as the bitmap pole: 40 points per second.
					TimelineView(.animation) { ctx in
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
