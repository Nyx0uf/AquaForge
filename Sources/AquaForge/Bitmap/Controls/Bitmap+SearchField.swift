import SwiftUI

extension Bitmap {
	/// Rounded Aqua search field with a magnifying glass and, once there is text, a clear button.
	public struct SearchField: View {
		@Binding var text: String

		/// - Parameter text: the search string; the clear button empties it.
		public init(text: Binding<String>) {
			self._text = text
		}

		public var body: some View {
			ZStack {
				ThreeSlice("search_bezel", height: 22)
				HStack(spacing: 2) {
					Bitmap.image("search_glass").interpolation(.none)
					TextField(text: $text) { Text("Search", bundle: .module) }
						.textFieldStyle(.plain)
						.font(.system(size: 12))
					if !text.isEmpty {
						Button { text = "" } label: { Bitmap.image("search_cancel").interpolation(.none) }
							.buttonStyle(.plain)
							.accessibilityLabel(Text("Clear", bundle: .module))
					}
				}
				.padding(.leading, 4)
				.padding(.trailing, 5)
				.offset(y: -1)
			}
			.frame(height: 22)
			// The field is white Aqua artwork in any window: keep its text and placeholder dark.
			.environment(\.colorScheme, .light)
		}
	}
}
