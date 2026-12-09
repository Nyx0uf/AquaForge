import SwiftUI

extension Vector {
	/// Vector redraw of the slider's groove, sampled from slider_track_1/2/3: a 5-point capsule,
	/// dark along its top edge and lighter toward the bottom, with a dark rim around its rounded ends. It stretches to the width it is given.
	public struct SliderTrack: View {
		public init() {}

		public var body: some View {
			Capsule()
				.fill(LinearGradient(
					stops: [
						.init(color: Color(artworkHex: 0x6A5F5D), location: 0.1),
						.init(color: Color(artworkHex: 0x939190), location: 0.3),
						.init(color: Color(artworkHex: 0xB1B1B1), location: 0.55),
						.init(color: Color(artworkHex: 0xB2B0B0), location: 0.75),
						.init(color: Color(artworkHex: 0xA59E9C), location: 1)
					],
					startPoint: .top,
					endPoint: .bottom
				))
				// A 1-point outline that matches the top and bottom rows, so only the rounded ends get
				// the original's dark rim.
				.overlay(
					Capsule().strokeBorder(LinearGradient(
						stops: [
							.init(color: Color(artworkHex: 0x6A5F5D), location: 0.1),
							.init(color: Color(artworkHex: 0x807876), location: 0.5),
							.init(color: Color(artworkHex: 0xA59E9C), location: 0.9)
						],
						startPoint: .top,
						endPoint: .bottom
					), lineWidth: 1)
				)
				.frame(height: 5)
				.modifier(DarkArtwork())
				// Decorative: the control drawing this glyph describes itself to VoiceOver.
				.accessibilityHidden(true)
		}
	}
}
