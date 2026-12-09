@_spi(Bitmap) import AquaForge
import SwiftUI

extension Bitmap {
	/// One window button of `Bitmap.TrafficLights`; `hovering` comes from the whole group, like in Aqua.
	struct TrafficLightButton: View {
		/// Asset name part: `close`, `min` or `zoom`.
		let kind: String
		/// What VoiceOver calls the button.
		let title: Text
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
				.accessibilityValue(dirty ? Text("unsaved changes") : Text(verbatim: ""))
		}
	}
}
