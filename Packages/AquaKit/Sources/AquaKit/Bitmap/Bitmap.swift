import SwiftUI
import AppKit

/// Controls rendered from the original Snow Leopard (10.6) 1x PNGs in `Bitmap/Assets`.
/// Pixel-exact, but soft/blocky on Retina. See `Vector` for resolution-independent redraws.
public enum Bitmap {
	/// Loads a bundled Aqua PNG by file name (without extension).
	public static func image(_ name: String) -> Image {
		if let ns = Bundle.module.image(forResource: name) {
			return Image(nsImage: ns)
		}
		assertionFailure("Missing Aqua asset \(name)")
		return Image(systemName: "questionmark.square.dashed")
	}
}
