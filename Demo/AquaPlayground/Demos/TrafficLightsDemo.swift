import AquaForge
import SwiftUI

/// Window buttons in an active window (hover for the symbols; "Unsaved changes" shows the dirty dot)
/// and in an inactive one. They have no window, so clicking them does nothing.
struct TrafficLightsDemo: View {
	let family: ControlFamily
	@Bindable var model: DemoModel

	var body: some View {
		switch family {
			case .bitmap:
				HStack(spacing: 24) {
					Bitmap.TrafficLights(window: nil, isDirty: model.dirty)
					Bitmap.TrafficLights(window: nil, isDirty: model.dirty)
						.environment(\.controlActiveState, .inactive)
				}

			case .vector:
				HStack(spacing: 24) {
					Aqua.TrafficLights(window: nil, isDirty: model.dirty)
					Aqua.TrafficLights(window: nil, isDirty: model.dirty)
						.environment(\.controlActiveState, .inactive)
				}
		}
	}
}
