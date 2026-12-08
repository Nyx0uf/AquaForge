import AquaKit
import SwiftUI

/// Unified titlebar and toolbar, Snow Leopard style.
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
					Bitmap.TrafficLights(window: window, dirty: model.dirty)
					Spacer()
				}
				.padding(.leading, 8)
			}
			.frame(height: 22)

			HStack(spacing: 10) {
				Bitmap.SegmentedControl(segments: ["Icons", "List", "Columns"], selection: $model.segment)
				Spacer()
				Bitmap.SearchField(text: $model.search).frame(width: 180)
			}
			.padding(.horizontal, 10)
			.padding(.bottom, 8)
		}
		.background(AquaTitlebarBackground())
	}
}
