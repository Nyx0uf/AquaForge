import SwiftUI

extension Aqua {
	/// One window button of `Aqua.TrafficLights`; `isHovering` comes from the whole group, like in Aqua.
	struct TrafficLightButton: View {
		let kind: TrafficLightKind
		/// What VoiceOver calls the button.
		let title: Text
		let isHovering: Bool
		let isDirty: Bool
		let action: () -> Void
		@Environment(\.controlActiveState) private var activeState

		var body: some View {
			Button(action: action) { EmptyView() }
				.buttonStyle(TrafficLightStyle(
					kind: kind,
					isHovering: isHovering,
					isInactive: activeState == .inactive,
					isDirty: isDirty
				))
				.accessibilityLabel(title)
				.accessibilityValue(isDirty ? Text("unsaved changes", bundle: .module) : Text(verbatim: ""))
		}
	}
}
