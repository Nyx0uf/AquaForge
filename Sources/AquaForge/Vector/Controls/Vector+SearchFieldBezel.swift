import SwiftUI

extension Vector {
	/// Vector redraw of the search field's capsule bezel (search_bezel_1…3), without its icons or text.
	///
	/// Fills its frame (22 points tall at 1x): drawn in the original 22-point-tall design space and scaled
	/// by `height / 22`; the width stretches like the bitmap's middle slice.
	public struct SearchFieldBezel: View {
		public init() {}

		public var body: some View {
			Canvas { ctx, canvasSize in
				// Nothing to draw at zero height, where the scale would be 0 and the width infinite.
				guard canvasSize.height > 0 else { return }

				let s = canvasSize.height / 22
				ctx.scaleBy(x: s, y: s)
				let rect = CGRect(x: 0, y: 0, width: max(canvasSize.width / s, 22), height: 22)
				let capsule = Capsule()
				let top = CGPoint(x: rect.midX, y: rect.minY)
				let bottom = CGPoint(x: rect.midX, y: rect.maxY)

				// 1. White field.
				ctx.fill(capsule.path(in: rect), with: .color(.white))

				// 2. Three crisp one-pixel rings, inside out, with colours sampled from the artwork.
				// Each ring is a vertical gradient: the light ones fade to white down the ends.
				let third = [(0xFAFAFA, 0.0), (0xFEFEFE, 0.35), (0xFFFFFF, 0.5)]
				let second = [(0xD8D8D8, 0.0), (0xEDEDED, 0.35), (0xF7F7F7, 0.5), (0xF1F1F1, 0.62), (0xFEFEFE, 0.9)]
				let rim = [
					(0x848484, 0.0),
					(0x848484, 0.25),
					(0x9A9A9A, 0.4),
					(0xBCBCBC, 0.5),
					(0xA8A8A8, 0.62),
					(0xA4A4A4, 0.8),
					(0xACACAC, 1.0)
				]
				for (inset, stops) in [(2.5, third), (1.5, second), (0.5, rim)] {
					ctx.stroke(
						capsule.path(in: rect.insetBy(dx: inset, dy: inset)),
						with: .linearGradient(
							Gradient(stops: stops.map { .init(color: Color(artworkHex: UInt32($0.0)), location: $0.1) }),
							startPoint: top,
							endPoint: bottom
						),
						lineWidth: 1
					)
				}

				// 3. The rim stays dark round the bottom corners, but the flat bottom run is light.
				let w = rect.width
				ctx.drawLayer { b in
					b.clip(to: capsule.path(in: rect))
					let light = Color(artworkHex: 0xE1E1E1)
					b.fill(
						Path(CGRect(x: 0, y: rect.maxY - 1, width: w, height: 1)),
						with: .linearGradient(
							Gradient(stops: [
								.init(color: light.opacity(0), location: 7 / w),
								.init(color: light, location: 12 / w),
								.init(color: light, location: 1 - 12 / w),
								.init(color: light.opacity(0), location: 1 - 7 / w)
							]),
							startPoint: CGPoint(x: 0, y: rect.maxY),
							endPoint: CGPoint(x: w, y: rect.maxY)
						)
					)
				}
			}
			// Dimmed in a dark window when used on its own; inside `SearchField`, which forces a light scheme and
			// dims the whole field, this sees light and leaves it alone.
			.modifier(DarkArtwork())
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}
	}
}
