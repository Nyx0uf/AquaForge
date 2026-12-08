import SwiftUI

/// Snow Leopard style unified titlebar/toolbar gradient (drawn, no bitmap needed).
public struct AquaTitlebarBackground: View {
	@Environment(\.controlActiveState) private var activeState

	public init() {}

	public var body: some View {
		let active = activeState != .inactive
		LinearGradient(
			colors: active
				? [Color(white: 0.91), Color(white: 0.75)]
				: [Color(white: 0.96), Color(white: 0.87)],
			startPoint: .top,
			endPoint: .bottom
		)
		.overlay(alignment: .top) { Color.white.opacity(0.6).frame(height: 1) }
		.overlay(alignment: .bottom) { Color(white: active ? 0.32 : 0.6).frame(height: 1) }
	}
}
