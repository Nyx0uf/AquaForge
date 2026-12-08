import SwiftUI

extension Bitmap {
	/// Vertical group of titled radio buttons; `selection` is the index of the chosen option.
	public struct RadioGroup: View {
		/// One label per option, in display order.
		let options: [Text]
		@Binding var selection: Int

		/// Creates a group whose options are looked up in the app's string table.
		public init(options: [LocalizedStringKey], selection: Binding<Int>) {
			self.init(labels: options.map { Text($0) }, selection: selection)
		}

		/// Creates a group that shows `options` as is, without localization.
		public init<S: StringProtocol>(options: [S], selection: Binding<Int>) {
			self.init(labels: options.map { Text($0) }, selection: selection)
		}

		private init(labels: [Text], selection: Binding<Int>) {
			self.options = labels
			self._selection = selection
		}

		public var body: some View {
			VStack(alignment: .leading, spacing: 4) {
				ForEach(options.indices, id: \.self) { i in
					Button { selection = i } label: { options[i] }
						.buttonStyle(GlyphRowStyle { pressed in
							Radio(isOn: selection == i, pressed: pressed)
						})
						.accessibilityAddTraits(selection == i ? .isSelected : [])
				}
			}
			.accessibilityElement(children: .contain)
		}
	}
}
