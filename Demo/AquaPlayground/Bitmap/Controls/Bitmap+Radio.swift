import AquaForge
import SwiftUI

extension Bitmap {
	/// Single radio glyph (18×18 bitmap).
	struct Radio: View {
		var isOn: Bool
		var isPressed: Bool
		@Environment(\.aquaAppearance) private var appearance
		@Environment(\.isEnabled) private var isEnabled

		/// Draws the glyph only; `RadioGroup` adds the titles and selection.
		/// - Parameters:
		///   - isOn: shows the selected dot.
		///   - isPressed: shows the darker pressed state.
		init(isOn: Bool, isPressed: Bool = false) {
			self.isOn = isOn
			self.isPressed = isPressed
		}

		var body: some View {
			Bitmap.image(Self.assetName(isOn: isOn, isPressed: isPressed, isEnabled: isEnabled, appearance: appearance)).interpolation(.none)
		}

		/// Name of the bundled 18×18 image for a radio state.
		static func assetName(
			isOn: Bool,
			isPressed: Bool = false,
			isEnabled: Bool = true,
			appearance: AquaAppearance = .blue
		) -> String {
			if !isEnabled { return "rb_clear_disabled+\(isOn ? "on" : "off")" }
			let tint = appearance == .graphite ? "graphite" : "blue"
			return isOn
				? (isPressed ? "rb_\(tint)_on+pressed" : "rb_\(tint)_active+on")
				: (isPressed ? "rb_clear_off+pressed" : "rb_clear_active+off")
		}
	}
}
