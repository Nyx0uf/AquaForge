import SwiftUI

/// Bold caption used for the Compare tab's row and column headers.
struct CompareHeader: View {
	let title: String
	@Environment(\.colorScheme) private var colorScheme

	var body: some View {
		Text(title)
			.font(.system(size: 11))
			.bold()
			.foregroundStyle(Color(white: colorScheme == .dark ? 0.75 : 0.25))
	}
}
