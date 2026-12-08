import AppKit
import SwiftUI

/// Hands the hosting `NSWindow` to SwiftUI so a custom Aqua titlebar can drive it,
/// and configures the window for custom chrome (transparent titlebar, system traffic lights hidden).
public struct WindowAccessor: NSViewRepresentable {
	/// Receives the window once the view is installed in it.
	@Binding var window: NSWindow?

	public init(window: Binding<NSWindow?>) {
		self._window = window
	}

	public func makeNSView(context: Context) -> WindowObservingView {
		let view = WindowObservingView()
		view.onWindowChange = { window = $0 }
		return view
	}

	public func updateNSView(_ nsView: WindowObservingView, context: Context) {}
}
