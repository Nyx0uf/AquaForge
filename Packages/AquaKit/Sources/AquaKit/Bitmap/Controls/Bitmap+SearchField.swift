import SwiftUI

extension Bitmap {
	public struct SearchField: View {
		@Binding var text: String

		public init(text: Binding<String>) {
			self._text = text
		}

		public var body: some View {
			ZStack {
				ThreeSlice("search_bezel", height: 22)
				HStack(spacing: 2) {
					Bitmap.image("search_glass").interpolation(.none)
					TextField("Search", text: $text)
						.textFieldStyle(.plain)
						.font(.system(size: 12))
					if !text.isEmpty {
						Button { text = "" } label: { Bitmap.image("search_cancel").interpolation(.none) }
							.buttonStyle(.plain)
					}
				}
				.padding(.leading, 4)
				.padding(.trailing, 5)
				.offset(y: -1)
			}
			.frame(height: 22)
		}
	}
}
