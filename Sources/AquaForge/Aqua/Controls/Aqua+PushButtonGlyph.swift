import SwiftUI

extension Aqua {
	/// Vector redraw of the Aqua push button artwork, without its label.
	///
	/// Fills its frame (32 points tall at 1x): drawn in the original 32-point-tall design space and scaled
	/// by `height / 32`; the width stretches like the bitmap's middle slice. `pulse` (0…1) blends a default button toward its darker pulsed look.
	public struct PushButtonGlyph: View {
		var isDefault: Bool
		var isPressed: Bool
		var isEnabled: Bool
		var pulse: Double

		/// Capsule of the glass body in the 32-point design space; x is the inset from each end.
		nonisolated static let glassRect = CGRect(x: 5.25, y: 4, width: 0, height: 20)
		@Environment(\.aquaAppearance) private var appearance

		/// - Parameters:
		///   - isDefault: draws the blue default button.
		///   - isPressed: draws the pressed button, blue like the default one.
		///   - isEnabled: `false` draws the disabled button; this glyph does not read `.disabled(_:)`.
		///   - pulse: from 0 to 1, blends a default button toward its darker pulsed look.
		public init(isDefault: Bool = false, isPressed: Bool = false, isEnabled: Bool = true, pulse: Double = 0) {
			self.isDefault = isDefault
			self.isPressed = isPressed
			self.isEnabled = isEnabled
			self.pulse = pulse
		}

		public var body: some View {
			Canvas { ctx, canvasSize in
				// Nothing to draw at zero height, where the scale would be 0 and the width infinite.
				guard canvasSize.height > 0 else { return }

				let s = canvasSize.height / 32
				ctx.scaleBy(x: s, y: s)
				Graphite.apply(to: &ctx, when: appearance == .graphite && isEnabled && (isPressed || isDefault), source: .pushButton, isPressed: isPressed)
				let width = canvasSize.width / s
				let rect = CGRect(
					x: Self.glassRect.minX,
					y: Self.glassRect.minY,
					width: max(width - 2 * Self.glassRect.minX, Self.glassRect.height),
					height: Self.glassRect.height
				)
				if !isEnabled {
					Self.draw(in: rect, palette: .disabled, context: &ctx)
				} else if isPressed {
					Self.draw(in: rect, palette: .pressed, context: &ctx)
				} else if isDefault {
					Self.draw(in: rect, palette: .blue, context: &ctx)
					if pulse > 0 {
						ctx.drawLayer { layer in
							layer.opacity = pulse
							Self.draw(in: rect, palette: .pulsed, shadow: false, context: &layer)
						}
					}
				} else {
					Self.draw(in: rect, palette: .clear, context: &ctx)
				}
			}
			// Fade the whole button at once, so the shadow doesn't show through the body.
			.opacity(isEnabled ? 1 : 0.5)
			.modifier(DarkArtwork(isEnabled: isEnabled))
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}

		static func draw(in rect: CGRect, palette p: PushButtonPalette, shadow: Bool = true, context ctx: inout GraphicsContext) {
			let capsule = Path(roundedRect: rect, cornerRadius: rect.height / 2)

			// 1. Crisp drop shadow: it darkens the lower curve of each end and leaves a dark line under the
			// bottom edge (alpha 0.61, then 0.24, in the original), but only a faint halo up the ends.
			if shadow {
				ctx.drawLayer { layer in
					layer.addFilter(.blur(radius: 0.6))
					layer.translateBy(x: 0, y: 1.2)
					layer.fill(capsule, with: .color(.black.opacity(0.72)))
				}
			}

			// 2. Glass body: the sampled vertical gradient, shaded toward both rounded ends.
			ctx.drawLayer { g in
				g.clip(to: capsule)
				g.fill(capsule, with: .linearGradient(
					Gradient(stops: p.fill),
					startPoint: CGPoint(x: rect.midX, y: rect.minY),
					endPoint: CGPoint(x: rect.midX, y: rect.maxY)
				))
				let shade = Gradient(stops: [
					.init(color: p.endShade, location: 0),
					.init(color: p.endShade.opacity(0.35), location: 0.35),
					.init(color: p.endShade.opacity(0), location: 1)
				])
				let reach: CGFloat = 7
				g.fill(Path(CGRect(x: rect.minX, y: rect.minY, width: reach, height: rect.height)), with: .linearGradient(
					shade,
					startPoint: CGPoint(x: rect.minX, y: rect.midY),
					endPoint: CGPoint(x: rect.minX + reach, y: rect.midY)
				))
				g.fill(Path(CGRect(x: rect.maxX - reach, y: rect.minY, width: reach, height: rect.height)), with: .linearGradient(
					shade,
					startPoint: CGPoint(x: rect.maxX, y: rect.midY),
					endPoint: CGPoint(x: rect.maxX - reach, y: rect.midY)
				))
			}

			// 3. Rim: dark along the top, lighter down the ends, gone at the bottom.
			ctx.stroke(
				Path(roundedRect: rect.insetBy(dx: 0.5, dy: 0.5), cornerRadius: rect.height / 2 - 0.5),
				with: .linearGradient(
					Gradient(stops: [
						.init(color: p.rimTop, location: 0),
						.init(color: p.rimTop, location: 0.06),
						.init(color: p.rimSide, location: 0.25),
						.init(color: p.rimSide, location: 0.6),
						.init(color: p.rimSide.opacity(0), location: 0.95)
					]),
					startPoint: CGPoint(x: rect.midX, y: rect.minY),
					endPoint: CGPoint(x: rect.midX, y: rect.maxY)
				),
				lineWidth: 1
			)
		}
	}
}
