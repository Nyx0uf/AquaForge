import SwiftUI
import AppKit

extension Bitmap {
	/// Classic 3-slice horizontal stretchable image: fixed left cap, stretched middle, fixed right cap.
	/// Expects assets named `<prefix>_1`, `<prefix>_2`, `<prefix>_3`.
	public struct ThreeSlice: View {
		let prefix: String
		var height: CGFloat

		public init(_ prefix: String, height: CGFloat) {
			self.prefix = prefix
			self.height = height
		}

		public var body: some View {
			HStack(spacing: 0) {
				Bitmap.image("\(prefix)_1").interpolation(.none)
				Bitmap.image("\(prefix)_2").resizable(resizingMode: .stretch).interpolation(.none)
				Bitmap.image("\(prefix)_3").interpolation(.none)
			}
			.frame(height: height)
		}
	}
}
