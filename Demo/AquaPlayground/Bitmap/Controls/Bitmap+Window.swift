@_spi(Bitmap) import AquaForge
import SwiftUI

extension Bitmap {
	/// A window's Aqua frame: a titlebar with the traffic lights and a centred title, above `content`.
	///
	/// It takes over the hosting window's chrome through `Aqua.WindowAccessor`, hiding the system traffic lights, so put it
	/// at the root of the window's content and let it fill the window (`.ignoresSafeArea()`).
	struct Window<Content: View>: View {
		/// The title centred in the titlebar.
		let title: Text
		var dirty: Bool
		let content: Content

		/// Creates a window whose title is looked up in the app's string table.
		/// - Parameter dirty: shows the unsaved-document dot in the close button.
		init(title: LocalizedStringKey, dirty: Bool = false, @ViewBuilder content: () -> Content) {
			self.init(label: Text(title), dirty: dirty, content: content())
		}

		/// Creates a window that shows `title` as is, without localization.
		/// - Parameter dirty: shows the unsaved-document dot in the close button.
		init<S: StringProtocol>(title: S, dirty: Bool = false, @ViewBuilder content: () -> Content) {
			self.init(label: Text(title), dirty: dirty, content: content())
		}

		private init(label: Text, dirty: Bool, content: Content) {
			self.title = label
			self.dirty = dirty
			self.content = content
		}

		var body: some View {
			WindowFrame(title: title, lights: { TrafficLights(window: $0, dirty: dirty) }, content: content)
		}
	}
}
