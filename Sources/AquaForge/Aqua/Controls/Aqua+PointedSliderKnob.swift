import SwiftUI

extension Aqua {
	/// Vector redraw of the pointed slider knob used with tick marks, sampled from slider_thumb_south (19×22 design
	/// space): a pentagon pointing up, shaded in rows, with a darker band inside a dark rim and a drop shadow below.
	public struct PointedSliderKnob: View {
		var isPressed: Bool
		/// Width in points; the height follows the 19×22 design.
		var size: CGFloat
		@Environment(\.aquaAppearance) private var appearance
		@Environment(\.controlActiveState) private var activeState

		/// - Parameters:
		///   - isPressed: shows the darker pressed state.
		///   - size: width in points, 19 at 1x; the height follows the 19×22 design.
		public init(isPressed: Bool = false, size: CGFloat = 19) {
			self.isPressed = isPressed
			self.size = size
		}

		/// Horizontal run of the slanted edges, in points per row, measured from the artwork's edge coverage.
		private static let slope: CGFloat = 1.05
		/// Top of the point and row where the slanted edges meet the straight sides, on the outer edge.
		private static let tipY: CGFloat = 1.45
		private static let shoulderY: CGFloat = tipY + 7.5 / slope

		/// The pentagon, moved in by `inset` horizontally (so the slanted edges keep the artwork's 1-pixel-wide
		/// bands) and ending at `bottom`, with its lower corners rounded by `radius`.
		private static func pentagon(inset: CGFloat, bottom: CGFloat, radius: CGFloat) -> Path {
			var path = Path()
			path.move(to: CGPoint(x: 9.5, y: tipY + inset / slope))
			path.addLine(to: CGPoint(x: 17 - inset, y: shoulderY))
			path.addArc(tangent1End: CGPoint(x: 17 - inset, y: bottom), tangent2End: CGPoint(x: 2 + inset, y: bottom), radius: radius)
			path.addArc(tangent1End: CGPoint(x: 2 + inset, y: bottom), tangent2End: CGPoint(x: 2 + inset, y: shoulderY), radius: radius)
			path.addLine(to: CGPoint(x: 2 + inset, y: shoulderY))
			path.closeSubpath()
			return path
		}

		/// Opacity of the shadow's halo along the sides and the point, measured beside the artwork's straight sides.
		private static let haloOpacity = 0.12

		/// The outer edge: the rim's outside.
		private static let outline = pentagon(inset: 0, bottom: 19, radius: 2)
		/// Inside the 1-pixel rim, which also runs along the bottom (row 18).
		private static let insideRim = pentagon(inset: 1, bottom: 18, radius: 1)
		/// Inside the first inner band, which runs along the sides and the point but not the bottom.
		private static let insideBand = pentagon(inset: 2, bottom: 18, radius: 1)
		/// Inside the second inner band: the middle of the body.
		private static let insideSecond = pentagon(inset: 3, bottom: 18, radius: 1)

		private var palette: PointedKnobPalette {
			switch (appearance, isPressed) {
				case (.blue, false):
					.blue

				case (.blue, true):
					.bluePressed

				case (.graphite, false):
					.graphite

				case (.graphite, true):
					.graphitePressed
			}
		}

		public var body: some View {
			let palette = palette
			Canvas { ctx, canvasSize in
				let s = canvasSize.width / 19
				ctx.scaleBy(x: s, y: s)
				// Drop shadow: a faint halo around the sides and the point, then two rows under the knob, darkest
				// right under it.
				ctx.drawLayer { layer in
					layer.clip(to: Path(CGRect(x: 0, y: 0, width: 19, height: 19)))
					layer.stroke(Self.outline, with: .color(.black.opacity(Self.haloOpacity)), lineWidth: 2)
				}
				for (row, opacity) in [(1.0, palette.shadow), (2.0, palette.shadowBelow)] {
					ctx.drawLayer { layer in
						layer.clip(to: Path(CGRect(x: 0, y: 18 + row, width: 19, height: 1)))
						layer.translateBy(x: 0, y: row)
						layer.fill(Self.outline, with: .color(.black.opacity(opacity)))
					}
				}
				// Each shading runs from the point (row 2) to the bottom rim (row 18), one stop per pixel row.
				let top = CGPoint(x: 0, y: 2)
				let bottom = CGPoint(x: 0, y: 19)
				let layers = [
					(Self.outline, palette.rim),
					(Self.insideRim, palette.inner),
					(Self.insideBand, palette.innerSecond),
					(Self.insideSecond, palette.centre)
				]
				for (shape, colors) in layers {
					ctx.fill(shape, with: .linearGradient(PointedKnobPalette.rows(colors), startPoint: top, endPoint: bottom))
				}
			}
			.frame(width: size, height: size * 22 / 19)
			// In an inactive window the knob loses its tint, as the round knob does.
			.saturation(activeState == .inactive ? 0 : 1)
			.modifier(DarkArtwork())
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}
	}
}
