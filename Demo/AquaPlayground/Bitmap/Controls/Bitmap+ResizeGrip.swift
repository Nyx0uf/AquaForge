@_spi(Bitmap) import AquaForge
import SwiftUI

extension Bitmap {
	/// Window resize grip for the bottom-right corner.
	struct ResizeGrip: View {
		/// Whether to draw the artwork's white square with its grey top and left edge, or only the grooves.
		var showsBackground: Bool

		/// - Parameter showsBackground: `false` draws only the grooves, so the grip sits on the window's own
		///   background; it uses resize_grip_grooves, the original with everything but the grooves made transparent.
		init(showsBackground: Bool = true) {
			self.showsBackground = showsBackground
		}

		var body: some View {
			Bitmap.image(showsBackground ? "resize_grip" : "resize_grip_grooves").interpolation(.none)
		}
	}
}
