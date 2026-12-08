import SwiftUI

extension Vector {
	/// Vector redraw of the slider's groove, sampled from slider_track_1/2/3: a 5-point capsule,
	/// dark along its top edge and lighter toward the bottom. It stretches to the width it is given.
	public struct SliderTrack: View {
		public init() {}

		public var body: some View {
			Capsule()
				.fill(LinearGradient(
					stops: [
						.init(color: Color(hex: 0x5E5452), location: 0),
						.init(color: Color(hex: 0x939190), location: 0.3),
						.init(color: Color(hex: 0xB1B1B1), location: 0.55),
						.init(color: Color(hex: 0xB2B0B0), location: 0.75),
						.init(color: Color(hex: 0xA59E9C), location: 1)
					],
					startPoint: .top,
					endPoint: .bottom
				))
				.frame(height: 5)
				// Decorative: the control drawing this glyph describes itself to VoiceOver.
				.accessibilityHidden(true)
		}
	}
}
