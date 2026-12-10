import AppKit
import SwiftUI

extension Aqua {
	/// Hands the hosting `NSWindow` to SwiftUI so a custom Aqua titlebar can drive it,
	/// and configures the window for custom chrome: full-size content under a transparent titlebar, system traffic
	/// lights and title hidden, and the window movable by dragging its background, since it has no system titlebar left.
	public struct WindowAccessor: NSViewRepresentable {
		/// Receives the window once the view is installed in it.
		@Binding var window: NSWindow?

		/// - Parameter window: set to the hosting window once the view is installed, and to `nil` when it leaves it.
		public init(window: Binding<NSWindow?>) {
			self._window = window
		}

		public func makeNSView(context: Context) -> WindowObservingView {
			let view = WindowObservingView()
			view.onWindowChange = { window = $0 }
			return view
		}

		/// Points the view at the current binding, which may have changed since `makeNSView`.
		public func updateNSView(_ nsView: WindowObservingView, context: Context) {
			nsView.onWindowChange = { window = $0 }
		}
	}
}
