import AquaForge
import SwiftUI

/// Unified titlebar and toolbar, Snow Leopard style. The toolbar's segmented control switches tabs.
struct DemoTitlebar: View {
	let window: NSWindow?
	@Bindable var model: DemoModel

	var body: some View {
		VStack(spacing: 6) {
			ZStack {
				Text("Aqua Playground")
					.font(.system(size: 13))
					.foregroundStyle(Color(white: 0.2))
					.shadow(color: .white.opacity(0.8), radius: 0, y: 1)
				HStack {
					Vector.TrafficLights(window: window, dirty: model.dirty)
					Spacer()
					Vector.Checkbox(title: "Graphite", isOn: $model.graphite)
				}
				.padding(.horizontal, 8)
			}
			.frame(height: 22)

			Vector.SegmentedControl(segments: DemoTab.allCases.map(\.title), selection: tabIndex)
				.padding(.bottom, 8)
		}
		.frame(maxWidth: .infinity)
		.background(AquaTitlebarBackground())
	}

	/// Bridges the segmented control's index to the model's `DemoTab`.
	private var tabIndex: Binding<Int> {
		Binding(
			get: { model.tab.rawValue },
			set: { model.tab = DemoTab(rawValue: $0) ?? .bitmap }
		)
	}
}
