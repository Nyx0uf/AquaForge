import SwiftUI

extension Bitmap {
	/// Single radio glyph (18×18 bitmap).
	public struct Radio: View {
		var isOn: Bool
		var pressed: Bool

		public init(isOn: Bool, pressed: Bool = false) {
			self.isOn = isOn
			self.pressed = pressed
		}

		public var body: some View {
			Bitmap.image(Self.assetName(isOn: isOn, pressed: pressed)).interpolation(.none)
		}

		public static func assetName(isOn: Bool, pressed: Bool = false) -> String {
			isOn
				? (pressed ? "rb_blue_on+pressed" : "rb_blue_active+on")
				: (pressed ? "rb_clear_off+pressed" : "rb_clear_active+off")
		}
	}
}
