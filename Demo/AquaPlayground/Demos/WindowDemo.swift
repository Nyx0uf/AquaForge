import SwiftUI

/// Two small windows, active then inactive, showing the titlebar, traffic lights and title above some content.
///
/// A `Window` drives the window that hosts it, which here is the demo's own, so the previews ignore clicks and are
/// hidden from VoiceOver: their close button would close the demo. The Traffic Lights demo shows rollover and pressing.
struct WindowDemo: View {
	let family: ControlFamily
	let model: DemoModel

	var body: some View {
		VStack(alignment: .leading, spacing: 10) {
			WindowPreview(family: family, dirty: model.dirty)
			WindowPreview(family: family, dirty: model.dirty)
				.environment(\.controlActiveState, .inactive)
		}
		.allowsHitTesting(false)
		.accessibilityHidden(true)
	}
}
