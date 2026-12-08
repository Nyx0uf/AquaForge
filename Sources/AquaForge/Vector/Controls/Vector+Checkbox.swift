import SwiftUI

extension Vector {
	/// Vector counterpart of `Bitmap.Checkbox`, with the same API: a titled checkbox that toggles `isOn`.
	public struct Checkbox: View {
		/// The label next to the box.
		let title: Text
		@Binding var isOn: Bool
		var mixed: Bool

		/// Creates a checkbox whose title is looked up in the app's string table.
		public init(title: LocalizedStringKey, isOn: Binding<Bool>, mixed: Bool = false) {
			self.init(label: Text(title), isOn: isOn, mixed: mixed)
		}

		/// Creates a checkbox that shows `title` as is, without localization.
		public init<S: StringProtocol>(title: S, isOn: Binding<Bool>, mixed: Bool = false) {
			self.init(label: Text(title), isOn: isOn, mixed: mixed)
		}

		private init(label: Text, isOn: Binding<Bool>, mixed: Bool) {
			self.title = label
			self._isOn = isOn
			self.mixed = mixed
		}

		public var body: some View {
			Button { isOn.toggle() } label: { title }
				.buttonStyle(GlyphRowStyle { pressed in
					CheckboxGlyph(isOn: isOn, mixed: mixed, pressed: pressed)
				})
				.checkboxAccessibility(isOn: isOn, mixed: mixed)
		}
	}
}
