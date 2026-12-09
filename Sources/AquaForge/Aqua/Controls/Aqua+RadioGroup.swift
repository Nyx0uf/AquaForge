import SwiftUI

extension Aqua {
	/// A column of Aqua radio buttons with titles, one per option.
	///
	/// `selection` can be any `Hashable` value, such as an enum, as with SwiftUI's `Picker`. The `options:`
	/// initializers bind the index of the chosen option instead.
	public struct RadioGroup<Value: Hashable>: View {
		/// The value of each option, in display order.
		let values: [Value]
		/// One label per option, matching `values`.
		let labels: [Text]
		@Binding var selection: Value

		/// Creates a group with one option per element of `values`, labelled by `title`.
		public init(values: [Value], selection: Binding<Value>, title: (Value) -> Text) {
			self.values = values
			self.labels = values.map(title)
			self._selection = selection
		}

		/// Creates a group with one option per case of `Value`, in declaration order, labelled by `title`.
		public init(selection: Binding<Value>, title: (Value) -> Text) where Value: CaseIterable {
			self.init(values: Array(Value.allCases), selection: selection, title: title)
		}

		public var body: some View {
			VStack(alignment: .leading, spacing: 4) {
				ForEach(values.indices, id: \.self) { i in
					Button { selection = values[i] } label: { labels[i] }
						.buttonStyle(GlyphRowStyle { pressed in
							Radio(isOn: selection == values[i], isPressed: pressed)
						})
				}
			}
			.pickerAccessibility(values: values, labels: labels, selection: $selection, style: .radioGroup)
		}
	}
}

extension Aqua.RadioGroup where Value == Int {
	/// Creates a group whose options are looked up in the app's string table; `selection` is the index of the
	/// chosen one.
	public init(options: [LocalizedStringKey], selection: Binding<Int>) {
		self.init(values: Array(options.indices), selection: selection) { Text(options[$0]) }
	}

	/// Creates a group that shows `options` as is, without localization; `selection` is the index of the chosen one.
	public init<S: StringProtocol>(options: [S], selection: Binding<Int>) {
		self.init(values: Array(options.indices), selection: selection) { Text(options[$0]) }
	}
}
