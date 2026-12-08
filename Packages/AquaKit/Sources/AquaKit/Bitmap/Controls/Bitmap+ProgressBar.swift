import SwiftUI

extension Bitmap {
	/// Progress bar. `value == nil` shows the animated barber pole.
	public struct ProgressBar: View {
		var value: Double?

		public init(value: Double?) {
			self.value = value
		}

		public var body: some View {
			ZStack(alignment: .leading) {
				ThreeSlice("prog_track", height: 18)
				GeometryReader { geo in
					if let value {
						Bitmap.image("prog_fill")
							.resizable(resizingMode: .tile)
							.interpolation(.none)
							.frame(width: max(0, geo.size.width * value))
					} else {
						TimelineView(.animation) { ctx in
							let t = ctx.date.timeIntervalSinceReferenceDate
							let shift = CGFloat((t * 40).truncatingRemainder(dividingBy: 34))
							Bitmap.image("prog_barber")
								.resizable(resizingMode: .tile)
								.interpolation(.none)
								.frame(width: geo.size.width + 34)
								.offset(x: shift - 34)
						}
						.frame(width: geo.size.width, alignment: .leading)
						.clipped()
					}
				}
				.padding(.horizontal, 1)
			}
			.frame(height: 18)
		}
	}
}
