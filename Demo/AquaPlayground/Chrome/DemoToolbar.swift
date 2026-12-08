import AquaForge
import SwiftUI

/// Row at the top of the window's content: light, dark or system appearance on the left, the tabs in the middle,
/// Graphite on the right.
struct DemoToolbar: View {
	@Bindable var model: DemoModel

	var body: some View {
		HStack {
			Vector.SegmentedControl(segments: DemoColorScheme.allCases.map(\.title), selection: schemeIndex)
			Spacer()
			Vector.SegmentedControl(segments: DemoTab.allCases.map(\.title), selection: tabIndex)
			Spacer()
			Vector.Checkbox(title: "Graphite", isOn: $model.graphite)
		}
		.padding(.horizontal, 12)
		.padding(.vertical, 8)
	}

	/// Bridges the segmented control's index to the model's `DemoTab`.
	private var tabIndex: Binding<Int> {
		Binding(
			get: { model.tab.rawValue },
			set: { model.tab = DemoTab(rawValue: $0) ?? .bitmap }
		)
	}

	/// Bridges the appearance control's index to the model's `DemoColorScheme`.
	private var schemeIndex: Binding<Int> {
		Binding(
			get: { model.colorScheme.rawValue },
			set: { model.colorScheme = DemoColorScheme(rawValue: $0) ?? .system }
		)
	}
}
