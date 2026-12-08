import SwiftUI

extension Vector {
	/// Drop shadow under an Aqua glass shape, in the control's design-space points.
	public struct GlassShadow: Sendable {
		public var offset: CGFloat
		public var blur: CGFloat
		public var opacity: Double

		public init(offset: CGFloat, blur: CGFloat, opacity: Double) {
			self.offset = offset
			self.blur = blur
			self.opacity = opacity
		}

		/// Diffuse shadow of round controls (radio buttons).
		public static let soft = GlassShadow(offset: 0.9, blur: 0.9, opacity: 0.42)

		/// Tighter, darker shadow of square controls (checkboxes), sampled from cb_clear_active+off.
		public static let crisp = GlassShadow(offset: 1.1, blur: 0.55, opacity: 0.6)
	}
}
