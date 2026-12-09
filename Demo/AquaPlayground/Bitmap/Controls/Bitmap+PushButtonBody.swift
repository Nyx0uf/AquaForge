@_spi(Bitmap) import AquaForge
import SwiftUI

extension Bitmap {
	struct PushButtonBody<Label: View>: View {
		let label: Label
		let pressed: Bool
		let isDefault: Bool
		let enabled: Bool
		@Environment(\.controlActiveState) private var activeState
		@Environment(\.accessibilityReduceMotion) private var reduceMotion
		@Environment(\.aquaAppearance) private var appearance

		var body: some View {
			// With Reduce Motion the default button stays solid blue instead of pulsing.
			let throbbing = isDefault && enabled && !pressed && activeState != .inactive && !reduceMotion
			let resting = PushButtonStyle.assetPrefix(
				isDefault: isDefault && activeState != .inactive,
				pressed: pressed,
				isEnabled: enabled,
				appearance: appearance
			)
			let tint = appearance == .graphite ? "graphite" : "blue"
			ZStack {
				if throbbing {
					// Cross-fade blue ↔ pulsed artwork. The fade takes 1.8 s, so 30 frames a second is plenty.
					TimelineView(.animation(minimumInterval: 1.0 / 30)) { ctx in
						let t = ctx.date.timeIntervalSinceReferenceDate
						let phase = (sin(t * .pi / 0.9) + 1) / 2
						ZStack {
							ThreeSlice("push_\(tint)_Untagged", height: 32)
							ThreeSlice("push_\(tint)_pulsed", height: 32).opacity(phase)
						}
					}
				} else {
					ThreeSlice(resting, height: 32)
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
