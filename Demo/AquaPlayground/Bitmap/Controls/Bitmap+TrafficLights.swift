import SwiftUI
import AppKit

extension Bitmap {
	/// Close / minimize / zoom, with rollover glyphs, pressed, inactive and dirty-document states.
	struct TrafficLights: View {
		/// The window the buttons close, minimize and zoom; held weakly so the window can be deallocated once closed.
		weak var window: NSWindow?
		var isDirty: Bool
		@State private var isHovering = false

		/// - Parameter isDirty: shows the unsaved-document dot in the close button.
		init(window: NSWindow?, isDirty: Bool = false) {
			self.window = window
			self.isDirty = isDirty
		}

		var body: some View {
			HStack(spacing: 7) {
				TrafficLightButton(kind: "close", title: Text("Close"), isHovering: isHovering, isDirty: isDirty) { window?.performClose(nil) }
				TrafficLightButton(kind: "min", title: Text("Minimize"), isHovering: isHovering, isDirty: false) { window?.miniaturize(nil) }
				TrafficLightButton(kind: "zoom", title: Text("Zoom"), isHovering: isHovering, isDirty: false) { window?.zoom(nil) }
			}
			.onHover { isHovering = $0 }
			.accessibilityElement(children: .contain)
		}
	}
}
