import SwiftUI

/// Placeholder shown in the vector family for a control that only exists as a bitmap so far.
struct NotVectorizedYet: View {
	@Environment(\.colorScheme) private var colorScheme

	var body: some View {
		Text("Not redrawn yet")
			.font(.system(size: 11))
			.foregroundStyle(Color(white: colorScheme == .dark ? 0.6 : 0.45))
			.padding(.horizontal, 10)
			.padding(.vertical, 4)
			.overlay {
				RoundedRectangle(cornerRadius: 4)
					.strokeBorder(Color(white: colorScheme == .dark ? 0.4 : 0.6), style: StrokeStyle(lineWidth: 1, dash: [3, 2]))
			}
	}
}
