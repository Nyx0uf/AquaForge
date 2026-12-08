import SwiftUI

/// Bold caption used for the Compare tab's row and column headers.
struct CompareHeader: View {
	let title: String

	var body: some View {
		Text(title)
			.font(.system(size: 11))
			.bold()
			.foregroundStyle(Color(white: 0.25))
	}
}
