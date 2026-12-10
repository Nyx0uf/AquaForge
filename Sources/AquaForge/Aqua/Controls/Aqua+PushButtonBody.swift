import SwiftUI

extension Aqua {
	struct PushButtonBody<Label: View>: View {
		let label: Label
		let isPressed: Bool
		let isDefault: Bool
		let enabled: Bool
		@Environment(\.controlActiveState) private var activeState
		@Environment(\.accessibilityReduceMotion) private var reduceMotion

		var body: some View {
			// With Reduce Motion the default button stays solid blue instead of pulsing.
			let throbbing = isDefault && enabled && !isPressed && activeState != .inactive && !reduceMotion
			label
				.font(.system(size: 13))
				.foregroundStyle(enabled ? Color.black : Color.black.opacity(0.35))
				.padding(.horizontal, 22)
				.offset(y: -1)
				.frame(minWidth: 82, minHeight: 32)
				.background {
					if throbbing {
						// Same pulse as the bitmap button: blue to pulsed and back every 1.8 s; 30 fps is plenty.
						TimelineView(.animation(minimumInterval: 1.0 / 30)) { ctx in
							let t = ctx.date.timeIntervalSinceReferenceDate
							PushButtonGlyph(isDefault: true, pulse: (sin(t * .pi / 0.9) + 1) / 2)
						}
					} else {
						PushButtonGlyph(
							isDefault: isDefault && activeState != .inactive,
							isPressed: isPressed,
							isEnabled: enabled
						)
					}
				}
				.fixedSize()
		}
	}
}
