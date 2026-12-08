import SwiftUI
import AppKit

extension Bitmap {
	/// Close / minimize / zoom, with rollover glyphs, pressed, inactive and dirty-document states.
	public struct TrafficLights: View {
		let window: NSWindow?
		var dirty: Bool
		@Environment(\.controlActiveState) private var activeState
		@State private var hovering = false

		/// - Parameter dirty: shows the unsaved-document dot in the close button.
		public init(window: NSWindow?, dirty: Bool = false) {
			self.window = window
			self.dirty = dirty
		}

		public var body: some View {
			HStack(spacing: 7) {
				light("close", dirty: dirty) { window?.performClose(nil) }
				light("min") { window?.miniaturize(nil) }
				light("zoom") { window?.zoom(nil) }
			}
			.onHover { hovering = $0 }
		}

		private func light(_ kind: String, dirty: Bool = false, action: @escaping () -> Void) -> some View {
			Button(action: action) { EmptyView() }
				.buttonStyle(TrafficLightStyle(
					kind: kind,
					hovering: hovering,
					inactive: activeState == .inactive,
					dirty: dirty
				))
		}
	}
}
