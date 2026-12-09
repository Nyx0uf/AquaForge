import SwiftUI

/// Row at the top of the window's content: light, dark or system appearance on the left, the tabs centred, and
/// Graphite on the right.
///
/// All three are native controls: they change the demo, so they should not look like controls on show.
struct DemoToolbar: View {
	@Bindable var model: DemoModel

	var body: some View {
		ZStack {
			HStack {
				Picker("Appearance", selection: $model.colorScheme) {
					ForEach(DemoColorScheme.allCases, id: \.self) { scheme in
						Text(scheme.title).tag(scheme)
					}
				}
				.pickerStyle(.segmented)
				.labelsHidden()
				.fixedSize()
				Spacer()
				Toggle("Graphite", isOn: $model.graphite)
					.toggleStyle(.switch)
					.controlSize(.small)
			}
			// Centred in the window whatever the widths on either side.
			Picker("Tab", selection: $model.tab) {
				ForEach(DemoTab.allCases, id: \.self) { tab in
					Text(tab.title).tag(tab)
				}
			}
			.pickerStyle(.segmented)
			.labelsHidden()
			.fixedSize()
		}
		.padding(.horizontal, 12)
		.padding(.vertical, 8)
	}
}
