import AppKit
import SwiftUI

extension Aqua {
	/// The Aqua traffic lights: close, minimize and zoom, with rollover
	/// symbols, pressed, inactive and dirty-document states.
	public struct TrafficLights: View {
		/// The window the buttons close, minimize and zoom; held weakly so the window can be deallocated once closed.
		weak var window: NSWindow?
		var isDirty: Bool
		@State private var isHovering = false

		/// - Parameters:
		///   - window: the window the buttons act on, such as the one ``WindowAccessor`` provides; `nil` draws
		///     buttons that do nothing.
		///   - isDirty: shows the unsaved-document dot in the close button.
		public init(window: NSWindow?, isDirty: Bool = false) {
			self.window = window
			self.isDirty = isDirty
		}

		public var body: some View {
			HStack(spacing: 7) {
				TrafficLightButton(kind: .close, title: Text("Close", bundle: .module), isHovering: isHovering, isDirty: isDirty) { window?.performClose(nil) }
				TrafficLightButton(kind: .minimize, title: Text("Minimize", bundle: .module), isHovering: isHovering, isDirty: false) { window?.miniaturize(nil) }
				TrafficLightButton(kind: .zoom, title: Text("Zoom", bundle: .module), isHovering: isHovering, isDirty: false) { window?.zoom(nil) }
			}
			.onHover { isHovering = $0 }
			.accessibilityElement(children: .contain)
		}
	}
}
