import AquaForge
import SwiftUI

/// The bitmap push button artwork, 48 points wide (both 20-point caps and one 8-point middle slice),
/// scaled with nearest-neighbor sampling.
struct PixelatedPushButton: View {
	let isDefault: Bool
	let scale: CGFloat
	@Environment(\.aquaAppearance) private var appearance

	var body: some View {
		let prefix = Bitmap.PushButtonStyle.assetPrefix(isDefault: isDefault, appearance: appearance)
		HStack(spacing: 0) {
			PixelatedSlice(name: "\(prefix)_1", width: 20, scale: scale)
			PixelatedSlice(name: "\(prefix)_2", width: 8, scale: scale)
			PixelatedSlice(name: "\(prefix)_3", width: 20, scale: scale)
		}
	}
}
