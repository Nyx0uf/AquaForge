import SwiftUI

extension Bitmap {
	struct PushButtonBody<Label: View>: View {
		let label: Label
		let pressed: Bool
		let isDefault: Bool
		let enabled: Bool
		@Environment(\.controlActiveState) private var activeState

		var body: some View {
			let throbbing = isDefault && enabled && !pressed && activeState != .inactive
			ZStack {
				if !enabled {
					ThreeSlice("push_clear_disabled", height: 32)
				} else if pressed {
					ThreeSlice("push_blue_pressed", height: 32)
				} else if throbbing {
					// Cross-fade blue ↔ pulsed artwork.
					TimelineView(.animation) { ctx in
						let t = ctx.date.timeIntervalSinceReferenceDate
						let phase = (sin(t * .pi / 0.9) + 1) / 2
						ZStack {
							ThreeSlice("push_blue_Untagged", height: 32)
							ThreeSlice("push_blue_pulsed", height: 32).opacity(phase)
						}
					}
				} else {
					ThreeSlice("push_clear_Untagged", height: 32)
				}
				label
					.font(.system(size: 13))
					.foregroundStyle(enabled ? Color.black : Color.black.opacity(0.35))
					.padding(.horizontal, 22)
					.offset(y: -1)
			}
			.frame(minWidth: 82)
			.fixedSize()
		}
	}
}
