import SwiftUI
import AppKit

extension Bitmap {
	/// Window resize grip for the bottom-right corner.
	public struct ResizeGrip: View {
		public init() {}
		public var body: some View { Bitmap.image("resize_grip").interpolation(.none) }
	}
}
