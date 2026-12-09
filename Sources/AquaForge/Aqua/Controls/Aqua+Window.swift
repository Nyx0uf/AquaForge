import SwiftUI

extension Aqua {
	/// An Aqua window: a titlebar with the traffic lights and a
	/// centred title, above `content`.
	public struct Window<Content: View>: View {
		/// The title centred in the titlebar.
		let title: Text
		var isDirty: Bool
		let content: Content

		/// Creates a window whose title is looked up in the app's string table.
		/// - Parameters:
		///   - title: the title centred in the titlebar.
		///   - isDirty: shows the unsaved-document dot in the close button.
		///   - content: the window's content, which runs under the titlebar.
		public init(title: LocalizedStringKey, isDirty: Bool = false, @ViewBuilder content: () -> Content) {
			self.init(label: Text(title), isDirty: isDirty, content: content())
		}

		/// Creates a window that shows `title` as is, without localization.
		/// - Parameters:
		///   - title: the title centred in the titlebar.
		///   - isDirty: shows the unsaved-document dot in the close button.
		///   - content: the window's content, which runs under the titlebar.
		public init<S: StringProtocol>(title: S, isDirty: Bool = false, @ViewBuilder content: () -> Content) {
			self.init(label: Text(title), isDirty: isDirty, content: content())
		}

		private init(label: Text, isDirty: Bool, content: Content) {
			self.title = label
			self.isDirty = isDirty
			self.content = content
		}

		public var body: some View {
			WindowFrame(title: title, lights: { TrafficLights(window: $0, isDirty: isDirty) }, content: content)
		}
	}
}
