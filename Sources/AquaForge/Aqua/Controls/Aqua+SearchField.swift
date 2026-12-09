import SwiftUI

extension Aqua {
	/// An Aqua search field: rounded with a clear button.
	public struct SearchField: View {
		@Binding var text: String
		/// The placeholder shown while the field is empty, or `nil` for "Search".
		let prompt: Text?
		/// Dims the artwork when disabled; the text field greys its own text.
		@Environment(\.isEnabled) private var isEnabled

		/// - Parameters:
		///   - text: the search string; the clear button empties it.
		///   - prompt: the placeholder shown while the field is empty, "Search" by default.
		public init(text: Binding<String>, prompt: Text? = nil) {
			self._text = text
			self.prompt = prompt
		}

		public var body: some View {
			HStack(spacing: 2) {
				SearchGlass().opacity(artworkOpacity)
				TextField(text: $text) { prompt ?? Text("Search", bundle: .module) }
					.textFieldStyle(.plain)
					.font(.system(size: 12))
				if !text.isEmpty {
					Button { text = "" } label: { SearchCancel().opacity(artworkOpacity) }
						.buttonStyle(.plain)
						.accessibilityLabel(Text("Clear", bundle: .module))
				}
			}
			.padding(.leading, 4)
			.padding(.trailing, 5)
			.offset(y: -1)
			.frame(height: 22)
			.background { SearchFieldBezel().opacity(artworkOpacity) }
			// The field is white Aqua artwork in any window: keep its text and placeholder dark.
			.environment(\.colorScheme, .light)
			// Dimmed as a whole in a dark window, text included, since the field itself is forced light above.
			.modifier(DarkArtwork())
		}

		/// There is no disabled search field artwork. Disabled Aqua artwork is the untinted artwork at half opacity
		/// (checkboxes, radios, push buttons), and the search field is untinted.
		private var artworkOpacity: Double {
			isEnabled ? 1 : 0.5
		}
	}
}
