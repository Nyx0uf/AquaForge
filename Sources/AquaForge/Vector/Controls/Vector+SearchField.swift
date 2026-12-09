import SwiftUI

extension Vector {
	/// Vector counterpart of `Bitmap.SearchField`, with the same API: a rounded search field with a clear button.
	public struct SearchField: View {
		@Binding var text: String

		/// - Parameter text: the search string; the clear button empties it.
		public init(text: Binding<String>) {
			self._text = text
		}

		public var body: some View {
			HStack(spacing: 2) {
				SearchGlass()
				TextField(text: $text) { Text("Search", bundle: .module) }
					.textFieldStyle(.plain)
					.font(.system(size: 12))
				if !text.isEmpty {
					Button { text = "" } label: { SearchCancel() }
						.buttonStyle(.plain)
						.accessibilityLabel(Text("Clear", bundle: .module))
				}
			}
			.padding(.leading, 4)
			.padding(.trailing, 5)
			.offset(y: -1)
			.frame(height: 22)
			.background { SearchFieldBezel() }
			// The field is white Aqua artwork in any window: keep its text and placeholder dark.
			.environment(\.colorScheme, .light)
		}
	}
}
