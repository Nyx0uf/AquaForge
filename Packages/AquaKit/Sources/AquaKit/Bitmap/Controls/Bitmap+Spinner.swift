import SwiftUI

extension Bitmap {
	/// 12-step rotating spinner.
	public struct Spinner: View {
		public init() {}

		public var body: some View {
			TimelineView(.periodic(from: .now, by: 1.0 / 12)) { ctx in
				let step = Int(ctx.date.timeIntervalSinceReferenceDate * 12) % 12
				Bitmap.image("spinner").rotationEffect(.degrees(Double(step) * 30))
			}
			.frame(width: 32, height: 32)
			.accessibilityRepresentation {
				ProgressView()
			}
		}
	}
}
