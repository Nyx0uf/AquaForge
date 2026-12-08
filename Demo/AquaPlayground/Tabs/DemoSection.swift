import SwiftUI

/// Bold small caption above a group of controls.
struct DemoSection<Content: View>: View {
	let title: String
	@Environment(\.colorScheme) private var colorScheme
	@ViewBuilder let content: Content

	init(_ title: String, @ViewBuilder content: () -> Content) {
		self.title = title
		self.content = content()
	}

	var body: some View {
		VStack(alignment: .leading, spacing: 6) {
			Text(title).font(.system(size: 11)).bold().foregroundStyle(Color(white: colorScheme == .dark ? 0.75 : 0.25))
			content
		}
	}
}
