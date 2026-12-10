import SwiftUI

extension Aqua {
	/// An Aqua checkbox with a title that toggles `isOn`.
	///
	/// `isMixed` shows a dash, and the caller owns it: a click toggles `isOn` but leaves the dash until the caller
	/// clears `isMixed`.
	public struct Checkbox: View {
		/// The label next to the box.
		let title: Text
		@Binding var isOn: Bool
		/// Shows the dash for a partly selected set, whatever `isOn` is. The caller owns it: a click toggles `isOn`
		/// but leaves the dash until the caller clears `isMixed`, typically by watching `isOn` with `onChange(of:)`
		/// and setting every item in the set.
		var isMixed: Bool

		/// Creates a checkbox whose title is looked up in the app's string table.
		public init(title: LocalizedStringKey, isOn: Binding<Bool>, isMixed: Bool = false) {
			self.init(label: Text(title), isOn: isOn, isMixed: isMixed)
		}

		/// Creates a checkbox that shows `title` as is, without localization.
		public init<S: StringProtocol>(title: S, isOn: Binding<Bool>, isMixed: Bool = false) {
			self.init(label: Text(title), isOn: isOn, isMixed: isMixed)
		}

		private init(label: Text, isOn: Binding<Bool>, isMixed: Bool) {
			self.title = label
			self._isOn = isOn
			self.isMixed = isMixed
		}

		public var body: some View {
			Button { isOn.toggle() } label: { title }
				.buttonStyle(GlyphRowStyle { isPressed in
					CheckboxGlyph(isOn: isOn, isMixed: isMixed, isPressed: isPressed)
				})
				.checkboxAccessibility(isOn: isOn, isMixed: isMixed)
		}
	}
}
