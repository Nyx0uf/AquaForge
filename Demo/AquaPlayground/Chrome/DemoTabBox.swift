import AquaForge
import SwiftUI

/// The selected tab's content in a box, with the tab switcher straddling the box's top edge, as Snow Leopard drew
/// a tab view.
struct DemoTabBox: View {
	@Bindable var model: DemoModel
	@Environment(\.colorScheme) private var colorScheme

	/// Distance from the top of the 24-point segmented control to the middle of its glass (1 + 20 / 2), where the
	/// box's top edge runs.
	private let edgeOffset: CGFloat = 11

	var body: some View {
		DemoTabContent(model: model)
			// Starts the scrolling content below the tabs rather than under them.
			.padding(.top, 24 - edgeOffset)
			.clipShape(.rect(cornerRadius: 4))
			.background {
				RoundedRectangle(cornerRadius: 4)
					.fill(ink.opacity(0.04))
					.strokeBorder(ink.opacity(colorScheme == .dark ? 0.3 : 0.2))
			}
			.overlay(alignment: .top) {
				Aqua.SegmentedControl(selection: $model.tab) { Text($0.title) }
					.offset(y: -edgeOffset)
			}
			.padding(.top, edgeOffset)
			.padding([.horizontal, .bottom], 16)
	}

	/// Darkens the box in a light window and lightens it in a dark one.
	private var ink: Color {
		colorScheme == .dark ? .white : .black
	}
}
