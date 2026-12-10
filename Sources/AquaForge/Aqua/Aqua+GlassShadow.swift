import SwiftUI

extension Aqua {
	/// Drop shadow under an Aqua glass shape, in the control's design-space points.
	struct GlassShadow: Sendable {
		/// Downward offset, in design-space points.
		var offset: CGFloat
		/// Blur radius, in design-space points.
		var blur: CGFloat
		/// Opacity of the black shadow, from 0 to 1.
		var opacity: Double
		/// How far the shadow is pulled in on the left and right, in design-space points (negative widens it).
		var inset: CGFloat

		init(offset: CGFloat, blur: CGFloat, opacity: Double, inset: CGFloat = 0) {
			self.offset = offset
			self.blur = blur
			self.opacity = opacity
			self.inset = inset
		}

		/// Diffuse shadow of round controls (radio buttons).
		static let soft = GlassShadow(offset: 0.9, blur: 0.9, opacity: 0.42)

		/// Crisp shadow of radio buttons, sampled from rb_clear_active+off: a dark crescent right under
		/// the circle that also shows at its lower sides.
		static let radio = GlassShadow(offset: 1.2, blur: 0.7, opacity: 0.78, inset: -0.5)

		/// Shadow of the slider knob, sampled from slider_knob_active: a soft grey row under the knob.
		static let knob = GlassShadow(offset: 1, blur: 0.6, opacity: 0.65)

		/// Faint one-row shadow under square controls (checkboxes), sampled from cb_clear_active+off.
		static let crisp = GlassShadow(offset: 0.8, blur: 0.5, opacity: 0.5, inset: 0.1)
	}
}
