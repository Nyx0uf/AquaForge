import SwiftUI

extension Vector {
	/// Drop shadow under an Aqua glass shape, in the control's design-space points.
	public struct GlassShadow: Sendable {
		public var offset: CGFloat
		public var blur: CGFloat
		public var opacity: Double
		/// How far the shadow is pulled in on the left and right, so it shows mostly below the shape.
		public var inset: CGFloat

		public init(offset: CGFloat, blur: CGFloat, opacity: Double, inset: CGFloat = 0) {
			self.offset = offset
			self.blur = blur
			self.opacity = opacity
			self.inset = inset
		}

		/// Diffuse shadow of round controls (radio buttons).
		public static let soft = GlassShadow(offset: 0.9, blur: 0.9, opacity: 0.42)

		/// Faint one-row shadow under square controls (checkboxes), sampled from cb_clear_active+off.
		public static let crisp = GlassShadow(offset: 0.8, blur: 0.5, opacity: 0.5, inset: 0.1)
	}
}
