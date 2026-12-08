import SwiftUI

extension Vector {
	/// Vector counterpart of `Bitmap.Checkbox`, with the same API: a titled checkbox that toggles `isOn`.
	public struct Checkbox: View {
		let title: String
		@Binding var isOn: Bool
		var mixed: Bool

		public init(title: String, isOn: Binding<Bool>, mixed: Bool = false) {
			self.title = title
			self._isOn = isOn
			self.mixed = mixed
		}

		public var body: some View {
			Button { isOn.toggle() } label: { Text(title) }
				.buttonStyle(GlyphRowStyle { pressed in
					CheckboxGlyph(isOn: isOn, mixed: mixed, pressed: pressed)
				})
				.checkboxAccessibility(isOn: isOn, mixed: mixed)
		}
	}
}
