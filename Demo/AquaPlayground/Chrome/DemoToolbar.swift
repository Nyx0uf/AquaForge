import AquaForge
import SwiftUI

/// Row at the top of the window's content: light, dark or system appearance on the left and Graphite on the right.
/// The tabs sit on the edge of `DemoTabBox` below it.
///
/// Both are Aqua controls, so the window looks like Snow Leopard in screenshots: a segmented control, and a checkbox,
/// as 10.6 had no switch. They sit outside the tab box, apart from the controls on show.
struct DemoToolbar: View {
	@Bindable var model: DemoModel

	var body: some View {
		HStack {
			Aqua.SegmentedControl(selection: $model.colorScheme) { Text($0.title) }
			Spacer()
			Aqua.Checkbox(title: "Graphite", isOn: $model.graphite)
		}
		.padding(.horizontal, 16)
		.padding(.vertical, 8)
	}
}
