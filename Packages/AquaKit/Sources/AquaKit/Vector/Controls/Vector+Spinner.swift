import SwiftUI

extension Vector {
	/// Vector counterpart of `Bitmap.Spinner`: the 12-step spinner, advancing one spoke 12 times a second.
	public struct Spinner: View {
		var size: CGFloat

		/// - Parameter size: side of the square, 32 points at 1x like the bitmap.
		public init(size: CGFloat = 32) {
			self.size = size
		}

		public var body: some View {
			TimelineView(.periodic(from: .now, by: 1.0 / 12)) { ctx in
				SpinnerGlyph(step: Int(ctx.date.timeIntervalSinceReferenceDate * 12) % 12, size: size)
			}
			.frame(width: size, height: size)
			.accessibilityRepresentation {
				ProgressView()
			}
		}
	}
}
