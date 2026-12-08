import SwiftUI
import AppKit

extension Bitmap {
	/// Close / minimize / zoom, with rollover glyphs, pressed, inactive and dirty-document states.
	public struct TrafficLights: View {
		let window: NSWindow?
		var dirty: Bool
		@State private var hovering = false

		/// - Parameter dirty: shows the unsaved-document dot in the close button.
		public init(window: NSWindow?, dirty: Bool = false) {
			self.window = window
			self.dirty = dirty
		}

		public var body: some View {
			HStack(spacing: 7) {
				TrafficLightButton(kind: "close", title: "Close", hovering: hovering, dirty: dirty) { window?.performClose(nil) }
				TrafficLightButton(kind: "min", title: "Minimize", hovering: hovering, dirty: false) { window?.miniaturize(nil) }
				TrafficLightButton(kind: "zoom", title: "Zoom", hovering: hovering, dirty: false) { window?.zoom(nil) }
			}
			.onHover { hovering = $0 }
			.accessibilityElement(children: .contain)
		}
	}
}
