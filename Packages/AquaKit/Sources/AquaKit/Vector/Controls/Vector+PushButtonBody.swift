import SwiftUI

extension Vector {
	struct PushButtonBody<Label: View>: View {
		let label: Label
		let pressed: Bool
		let isDefault: Bool
		let enabled: Bool
		@Environment(\.controlActiveState) private var activeState

		var body: some View {
			let throbbing = isDefault && enabled && !pressed && activeState != .inactive
			label
				.font(.system(size: 13))
				.foregroundStyle(enabled ? Color.black : Color.black.opacity(0.35))
				.padding(.horizontal, 22)
				.offset(y: -1)
				.frame(minWidth: 82, minHeight: 32)
				.background {
					if throbbing {
						// Same pulse as the bitmap button: blue to pulsed and back every 1.8 s.
						TimelineView(.animation) { ctx in
							let t = ctx.date.timeIntervalSinceReferenceDate
							PushButtonGlyph(isDefault: true, pulse: (sin(t * .pi / 0.9) + 1) / 2)
						}
					} else {
						PushButtonGlyph(pressed: pressed, isEnabled: enabled)
					}
				}
				.fixedSize()
		}
	}
}
