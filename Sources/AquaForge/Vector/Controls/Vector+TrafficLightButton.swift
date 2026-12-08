import SwiftUI

extension Vector {
	/// One window button of `Vector.TrafficLights`; `hovering` comes from the whole group, like in Aqua.
	struct TrafficLightButton: View {
		let kind: TrafficLightKind
		/// What VoiceOver calls the button.
		let title: String
		let hovering: Bool
		let dirty: Bool
		let action: () -> Void
		@Environment(\.controlActiveState) private var activeState

		var body: some View {
			Button(action: action) { EmptyView() }
				.buttonStyle(TrafficLightStyle(
					kind: kind,
					hovering: hovering,
					inactive: activeState == .inactive,
					dirty: dirty
				))
				.accessibilityLabel(title)
				.accessibilityValue(dirty ? "unsaved changes" : "")
		}
	}
}
