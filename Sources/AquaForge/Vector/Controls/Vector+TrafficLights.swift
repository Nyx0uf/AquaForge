import AppKit
import SwiftUI

extension Vector {
	/// Vector counterpart of `Bitmap.TrafficLights`, with the same API: close, minimize and zoom, with rollover
	/// symbols, pressed, inactive and dirty-document states.
	public struct TrafficLights: View {
		/// The window the buttons close, minimize and zoom; held weakly so the window can be deallocated once closed.
		weak var window: NSWindow?
		var dirty: Bool
		@State private var hovering = false

		/// - Parameter dirty: shows the unsaved-document dot in the close button.
		public init(window: NSWindow?, dirty: Bool = false) {
			self.window = window
			self.dirty = dirty
		}

		public var body: some View {
			HStack(spacing: 7) {
				TrafficLightButton(kind: .close, title: Text("Close", bundle: .module), hovering: hovering, dirty: dirty) { window?.performClose(nil) }
				TrafficLightButton(kind: .minimize, title: Text("Minimize", bundle: .module), hovering: hovering, dirty: false) { window?.miniaturize(nil) }
				TrafficLightButton(kind: .zoom, title: Text("Zoom", bundle: .module), hovering: hovering, dirty: false) { window?.zoom(nil) }
			}
			.onHover { hovering = $0 }
			.accessibilityElement(children: .contain)
		}
	}
}
