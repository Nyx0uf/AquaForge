@_spi(Bitmap) import AquaForge
import AppKit
import SwiftUI

/// Controls rendered from the original Snow Leopard (10.6) 1x PNGs in `Bitmap/Assets`.
/// Pixel-exact, but soft/blocky on Retina. See `Vector` for resolution-independent redraws.
enum Bitmap {
	/// Decoded artwork by file name. `Bundle.image(forResource:)` doesn't cache, and animated controls
	/// (the pulsing default button, the barber pole, the spinner) ask for the same images every frame.
	@MainActor private static var cache: [String: CGImage] = [:]

	/// Loads a bundled Aqua PNG by file name (without extension), at its original 1x size.
	///
	/// The image is decorative, so VoiceOver skips it: each control describes itself instead.
	@MainActor
	static func image(_ name: String) -> Image {
		if let cached = cache[name] {
			return Image(decorative: cached, scale: 1)
		}
		guard
			let nsImage = Bundle.main.image(forResource: name),
			let cgImage = nsImage.cgImage(forProposedRect: nil, context: nil, hints: nil) else {
			assertionFailure("Missing Aqua asset \(name)")
			return Image(systemName: "questionmark.square.dashed")
		}

		cache[name] = cgImage
		return Image(decorative: cgImage, scale: 1)
	}
}
