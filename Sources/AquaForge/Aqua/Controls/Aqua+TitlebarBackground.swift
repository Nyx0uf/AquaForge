import SwiftUI

extension Aqua {
	/// Snow Leopard style unified titlebar/toolbar gradient (drawn, no bitmap needed).
	///
	/// In a light appearance it is the original Aqua gradient. Aqua had no dark mode, so in a dark appearance it draws
	/// the same lit-from-above shape in greys that sit just above the system's dark window background.
	public struct TitlebarBackground: View {
		@Environment(\.controlActiveState) private var activeState
		@Environment(\.colorScheme) private var colorScheme

		public init() {}

		public var body: some View {
			let active = activeState != .inactive
			let dark = colorScheme == .dark
			LinearGradient(
				colors: TitlebarShades.gradient(active: active, dark: dark),
				startPoint: .top,
				endPoint: .bottom
			)
			.overlay(alignment: .top) { Color.white.opacity(dark ? 0.14 : 0.6).frame(height: 1) }
			.overlay(alignment: .bottom) { Color(white: TitlebarShades.bottomEdge(active: active, dark: dark)).frame(height: 1) }
		}
	}
}
