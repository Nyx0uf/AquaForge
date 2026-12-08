import SwiftUI

extension Bitmap {
	public struct Checkbox: View {
		let title: String
		@Binding var isOn: Bool
		var mixed: Bool
		@Environment(\.isEnabled) private var isEnabled

		public init(title: String, isOn: Binding<Bool>, mixed: Bool = false) {
			self.title = title
			self._isOn = isOn
			self.mixed = mixed
		}

		public var body: some View {
			Button { isOn.toggle() } label: { Text(title) }
				.buttonStyle(GlyphRowStyle { pressed in
					Bitmap.image(asset(pressed: pressed)).interpolation(.none)
				})
		}

		private func asset(pressed: Bool) -> String {
			if !isEnabled { return "cb_clear_disabled+\(isOn ? "onchecked" : "off")" }
			if mixed { return pressed ? "cb_blue_mixed+pressed" : "cb_blue_active+mixed" }
			if isOn { return pressed ? "cb_blue_onchecked+pressed" : "cb_blue_active+onchecked" }
			return pressed ? "cb_clear_off+pressed" : "cb_clear_active+off"
		}
	}
}
