@_spi(Bitmap) import AquaForge
import SwiftUI
import AppKit

extension Bitmap {
	/// Close / minimize / zoom, with rollover glyphs, pressed, inactive and dirty-document states.
	struct TrafficLights: View {
		/// The window the buttons close, minimize and zoom; held weakly so the window can be deallocated once closed.
		weak var window: NSWindow?
		var dirty: Bool
		@State private var hovering = false

		/// - Parameter dirty: shows the unsaved-document dot in the close button.
		init(window: NSWindow?, dirty: Bool = false) {
			self.window = window
			self.dirty = dirty
		}

		var body: some View {
			HStack(spacing: 7) {
				TrafficLightButton(kind: "close", title: Text("Close"), hovering: hovering, dirty: dirty) { window?.performClose(nil) }
				TrafficLightButton(kind: "min", title: Text("Minimize"), hovering: hovering, dirty: false) { window?.miniaturize(nil) }
				TrafficLightButton(kind: "zoom", title: Text("Zoom"), hovering: hovering, dirty: false) { window?.zoom(nil) }
			}
			.onHover { hovering = $0 }
			.accessibilityElement(children: .contain)
		}
	}
}
