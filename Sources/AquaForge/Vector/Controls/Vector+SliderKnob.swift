import SwiftUI

extension Vector {
	/// Vector redraw of the round blue slider knob, sampled from slider_knob_active / _pressed (21×21 design space).
	public struct SliderKnob: View {
		var pressed: Bool
		var size: CGFloat
		@Environment(\.aquaAppearance) private var appearance
		@Environment(\.controlActiveState) private var activeState

		public init(pressed: Bool = false, size: CGFloat = 21) {
			self.pressed = pressed
			self.size = size
		}

		/// The glass for the current state and appearance.
		private var palette: GlassPalette {
			switch (appearance, pressed) {
				case (.blue, false):
					.sliderKnob

				case (.blue, true):
					.sliderKnobPressed

				case (.graphite, false):
					.sliderKnobGraphite

				case (.graphite, true):
					.sliderKnobGraphitePressed
			}
		}

		public var body: some View {
			Canvas { ctx, canvasSize in
				let s = canvasSize.width / 21
				ctx.scaleBy(x: s, y: s)
				let rect = CGRect(x: 3, y: 2, width: 15, height: 15)
				Glass.draw(
					Path(ellipseIn: rect.insetBy(dx: 0.5, dy: 0.5)),
					in: rect,
					palette: palette,
					// Each state has its own fitted palette, pressed ones included.
					pressed: false,
					shadow: .knob,
					rimWidth: 1,
					context: &ctx
				)
			}
			.frame(width: size, height: size)
			// In an inactive window the knob loses its tint, as checkboxes do. There is no untinted knob artwork, so
			// this is the active knob with its colour removed, as in `Bitmap.Slider`.
			.saturation(activeState == .inactive ? 0 : 1)
			.modifier(DarkArtwork())
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}
	}
}
