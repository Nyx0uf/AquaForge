import SwiftUI

/// Bold small caption above a group of controls.
struct DemoSection<Content: View>: View {
	let title: String
	@ViewBuilder let content: Content

	init(_ title: String, @ViewBuilder content: () -> Content) {
		self.title = title
		self.content = content()
	}

	var body: some View {
		VStack(alignment: .leading, spacing: 6) {
			Text(title).font(.system(size: 11)).bold().foregroundStyle(Color(white: 0.25))
			content
		}
	}
}
