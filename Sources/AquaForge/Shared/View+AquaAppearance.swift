import SwiftUI

extension View {
	/// Draws the `Bitmap` and `Vector` controls in this view with the given Aqua colour variant.
	public func aquaAppearance(_ appearance: AquaAppearance) -> some View {
		environment(\.aquaAppearance, appearance)
	}
}
