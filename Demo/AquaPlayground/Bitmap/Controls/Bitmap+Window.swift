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
		var isDirty: Bool
		let content: Content

		/// Creates a window whose title is looked up in the app's string table.
		/// - Parameter isDirty: shows the unsaved-document dot in the close button.
		init(title: LocalizedStringKey, isDirty: Bool = false, @ViewBuilder content: () -> Content) {
			self.init(label: Text(title), isDirty: isDirty, content: content())
		}

		/// Creates a window that shows `title` as is, without localization.
		/// - Parameter isDirty: shows the unsaved-document dot in the close button.
		init<S: StringProtocol>(title: S, isDirty: Bool = false, @ViewBuilder content: () -> Content) {
			self.init(label: Text(title), isDirty: isDirty, content: content())
		}

		private init(label: Text, isDirty: Bool, content: Content) {
			self.title = label
			self.isDirty = isDirty
			self.content = content
		}

		var body: some View {
			WindowFrame(title: title, lights: { TrafficLights(window: $0, isDirty: isDirty) }, content: content)
		}
	}
}
