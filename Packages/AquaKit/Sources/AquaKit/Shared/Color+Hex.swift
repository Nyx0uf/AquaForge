import Foundation
import SwiftUI

extension Color {
	init(hex: UInt32, opacity: Double = 1) {
		self.init(
			.sRGB,
			red: Double((hex >> 16) & 0xFF) / 255,
			green: Double((hex >> 8) & 0xFF) / 255,
			blue: Double(hex & 0xFF) / 255,
			opacity: opacity
		)
	}

	/// A colour sampled from the Aqua artwork, adjusted to look as dark as the artwork does on screen.
	///
	/// The PNGs carry no colour profile, so their pixel values reach the screen unchanged, while a SwiftUI
	/// colour with the same values is colour-matched and comes out lighter, roughly `value^0.8` per channel.
	/// Raising each channel to the inverse power before drawing cancels that out.
	init(artworkHex hex: UInt32, opacity: Double = 1) {
		func channel(_ shift: UInt32) -> Double {
			pow(Double((hex >> shift) & 0xFF) / 255, 1.25)
		}

		self.init(.sRGB, red: channel(16), green: channel(8), blue: channel(0), opacity: opacity)
	}

	/// A grey from the Aqua artwork; see `init(artworkHex:opacity:)`.
	init(artworkWhite white: Double, opacity: Double = 1) {
		self.init(white: pow(white, 1.25), opacity: opacity)
	}
}
