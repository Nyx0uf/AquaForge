import AquaForge
import SwiftUI

/// The vector search field parts laid out like `PixelatedSearchField`: 60 points wide, with the
/// magnifying glass and, when `showsCancel`, the clear button.
struct VectorSearchFieldArt: View {
	let showsCancel: Bool
	let scale: CGFloat

	var body: some View {
		ZStack(alignment: .topLeading) {
			Vector.SearchFieldBezel()
				.frame(width: 60 * scale, height: 22 * scale)
			Vector.SearchGlass(size: 21 * scale)
				.offset(x: 4 * scale, y: 3 * scale)
			if showsCancel {
				Vector.SearchCancel(size: 15 * scale)
					.offset(x: 40 * scale, y: 3 * scale)
			}
		}
	}
}
