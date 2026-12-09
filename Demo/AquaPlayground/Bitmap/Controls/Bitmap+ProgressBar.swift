@_spi(Bitmap) import AquaForge
import SwiftUI

extension Bitmap {
	/// Progress bar. `value == nil` shows the animated barber pole.
	struct ProgressBar: View {
		var value: Double?
		@Environment(\.accessibilityReduceMotion) private var reduceMotion
		@Environment(\.aquaAppearance) private var appearance

		/// - Parameter value: the completed fraction, from 0 to 1 (clamped), or `nil` for an indeterminate barber pole.
		init(value: Double?) {
			self.value = value
		}

		var body: some View {
			ZStack(alignment: .leading) {
				ThreeSlice("prog_track", height: 18)
				GeometryReader { geo in
					if let value {
						Bitmap.image(appearance == .graphite ? "prog_fill_graphite" : "prog_fill")
							.resizable(resizingMode: .tile)
							.interpolation(.none)
							.frame(width: geo.size.width * min(max(value, 0), 1))
					} else {
						// 40 frames a second moves the 1x stripes exactly one pixel per frame. With Reduce Motion the
						// stripes stay still: they alone mark the bar as indeterminate.
						TimelineView(.animation(minimumInterval: 1.0 / 40, paused: reduceMotion)) { ctx in
							let t = ctx.date.timeIntervalSinceReferenceDate
							let shift = CGFloat((t * 40).truncatingRemainder(dividingBy: 34))
							Bitmap.image(appearance == .graphite ? "prog_barber_graphite" : "prog_barber")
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
