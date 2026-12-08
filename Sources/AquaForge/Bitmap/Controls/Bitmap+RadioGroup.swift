import SwiftUI

extension Bitmap {
	/// Vertical group of titled radio buttons; `selection` is the index of the chosen option.
	public struct RadioGroup: View {
		let options: [String]
		@Binding var selection: Int

		public init(options: [String], selection: Binding<Int>) {
			self.options = options
			self._selection = selection
		}

		public var body: some View {
			VStack(alignment: .leading, spacing: 4) {
				ForEach(options.indices, id: \.self) { i in
					Button { selection = i } label: { Text(options[i]) }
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
