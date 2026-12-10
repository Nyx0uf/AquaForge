import AppKit

extension Aqua {
	/// Empty view that reports the window it is moved into, used by `WindowAccessor`.
	public final class WindowObservingView: NSView {
		/// Called on the main actor whenever the view joins or leaves a window.
		var onWindowChange: ((NSWindow?) -> Void)?

		override public func viewDidMoveToWindow() {
			super.viewDidMoveToWindow()
			if let window {
				// Content runs under the titlebar, so the Aqua titlebar replaces the system one rather than sitting
				// below an empty strip, whatever the scene's window style.
				window.styleMask.insert(.fullSizeContentView)
				window.titlebarAppearsTransparent = true
				window.titleVisibility = .hidden
				window.isMovableByWindowBackground = true
				for kind: NSWindow.ButtonType in [.closeButton, .miniaturizeButton, .zoomButton] {
					window.standardWindowButton(kind)?.isHidden = true
				}
			}
			onWindowChange?(window)
		}
	}
}
