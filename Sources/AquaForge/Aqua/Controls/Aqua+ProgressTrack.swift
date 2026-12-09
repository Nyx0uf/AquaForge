import SwiftUI

extension Aqua {
	/// Vector redraw of the progress bar artwork: track (prog_track_1…3) with the blue fill (prog_fill) or,
	/// when `value` is nil, the barber pole (prog_barber).
	///
	/// Fills its frame (18 points tall at 1x): drawn in the original 18-point-tall design space and scaled
	/// by `height / 18`. `phase` scrolls the barber pole, in design points; it repeats every 34.
	public struct ProgressTrack: View {
		var value: Double?
		var phase: CGFloat

		/// Length of one light and one blue barber stripe, in design points.
		nonisolated static let barberPeriod: CGFloat = 34
		@Environment(\.aquaAppearance) private var appearance

		/// - Parameters:
		///   - value: the filled fraction, from 0 to 1 (clamped), or `nil` for the barber pole.
		///   - phase: how far the barber pole has scrolled, in design points; it repeats every 34.
		public init(value: Double?, phase: CGFloat = 0) {
			self.value = value
			self.phase = phase
		}

		public var body: some View {
			Canvas { ctx, canvasSize in
				// Nothing to draw at zero height, where the scale would be 0 and the width infinite.
				guard canvasSize.height > 0 else { return }

				let s = canvasSize.height / 18
				ctx.scaleBy(x: s, y: s)
				let width = max(canvasSize.width / s, 2)
				Self.drawTrack(width: width, context: &ctx)
				// Only the fill and the barber pole are coloured; the track stays neutral.
				Graphite.apply(to: &ctx, when: appearance == .graphite, source: value == nil ? .barber : .progress)
				let inner = CGRect(x: 1, y: 1, width: width - 2, height: 16)
				if let value {
					let filled = CGRect(x: inner.minX, y: inner.minY, width: inner.width * min(max(value, 0), 1), height: inner.height)
					Self.drawFill(in: filled, context: &ctx)
				} else {
					Self.drawBarber(in: inner, phase: phase, context: &ctx)
				}
			}
			.modifier(DarkArtwork())
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}

		/// White track with a grey top edge, 1-point grey ends, and a translucent line underneath.
		static func drawTrack(width: CGFloat, context ctx: inout GraphicsContext) {
			let body = CGRect(x: 0, y: 0, width: width, height: 17)
			ctx.fill(Path(body), with: .linearGradient(
				Gradient(stops: [
					.init(color: Color(artworkHex: 0xB0B0B0), location: 0.5 / 17),
					.init(color: Color(artworkHex: 0xF5F5F5), location: 1.5 / 17),
					.init(color: Color(artworkHex: 0xFEFEFE), location: 2.5 / 17),
					.init(color: .white, location: 3.5 / 17),
					.init(color: .white, location: 15.5 / 17),
					.init(color: Color(artworkHex: 0xDBDBDB), location: 16.5 / 17)
				]),
				startPoint: CGPoint(x: 0, y: 0),
				endPoint: CGPoint(x: 0, y: 17)
			))
			let ends = Gradient(stops: [
				.init(color: Color(artworkHex: 0xA5A5A5), location: 0.5 / 17),
				.init(color: Color(artworkHex: 0xC8C8C8), location: 1.5 / 17),
				.init(color: Color(artworkHex: 0xD8D8D8), location: 3 / 17),
				.init(color: Color(artworkHex: 0xD8D8D8), location: 15.5 / 17),
				.init(color: Color(artworkHex: 0xCCCCCC), location: 16.5 / 17)
			])
			for x in [0, width - 1] {
				ctx.fill(Path(CGRect(x: x, y: 0, width: 1, height: 17)), with: .linearGradient(
					ends,
					startPoint: CGPoint(x: 0, y: 0),
					endPoint: CGPoint(x: 0, y: 17)
				))
			}
			ctx.fill(Path(CGRect(x: 0, y: 17, width: width, height: 1)), with: .color(Color(artworkHex: 0x939393, opacity: 0.5)))
		}

		/// Blue fill with the original's soft vertical ripple: the trough colours, then the peak colours through a
		/// triangle-wave mask that peaks every `fillRipplePeriod` points.
		static func drawFill(in rect: CGRect, context ctx: inout GraphicsContext) {
			let vertical = (start: CGPoint(x: 0, y: rect.minY), end: CGPoint(x: 0, y: rect.maxY))
			ctx.fill(Path(rect), with: .linearGradient(fillTroughGradient, startPoint: vertical.start, endPoint: vertical.end))
			ctx.drawLayer { layer in
				layer.clip(to: Path(rect))
				layer.clipToLayer { mask in
					// The tile starts at the fill's left edge; its first trough is 14.5 points in.
					var x = rect.minX + 14.5 - fillRipplePeriod
					while x < rect.maxX {
						let wave = CGRect(x: x, y: rect.minY, width: fillRipplePeriod, height: rect.height)
						mask.fill(Path(wave), with: .linearGradient(
							Gradient(colors: [.black.opacity(0), .black, .black.opacity(0)]),
							startPoint: CGPoint(x: wave.minX, y: 0),
							endPoint: CGPoint(x: wave.maxX, y: 0)
						))
						x += fillRipplePeriod
					}
				}
				layer.fill(Path(rect), with: .linearGradient(fillPeakGradient, startPoint: vertical.start, endPoint: vertical.end))
			}
		}

		/// Blue stripes with light diagonal bands leaning right as they go down, about one point per row.
		static func drawBarber(in rect: CGRect, phase: CGFloat, context ctx: inout GraphicsContext) {
			let vertical = (start: CGPoint(x: 0, y: rect.minY), end: CGPoint(x: 0, y: rect.maxY))
			ctx.fill(Path(rect), with: .linearGradient(
				barberDarkGradient,
				startPoint: vertical.start,
				endPoint: vertical.end
			))
			ctx.drawLayer { layer in
				layer.clip(to: Path(rect))
				// Band mask, drawn upright in a sheared space so each band leans one point right per row.
				// Each band has the original's 5.6-point ramps either side of a 12-point plateau.
				layer.clipToLayer { mask in
					let referenceRow: CGFloat = 3.5
					mask.concatenate(CGAffineTransform(a: 1, b: 0, c: 1, d: 1, tx: -referenceRow, ty: 0))
					var u = rect.minX + 5 + phase.truncatingRemainder(dividingBy: barberPeriod) - 2 * barberPeriod
					while u < rect.maxX + referenceRow {
						let band = CGRect(x: u, y: rect.minY, width: barberBandWidth, height: rect.height)
						mask.fill(Path(band), with: .linearGradient(
							barberBandProfile,
							startPoint: CGPoint(x: band.minX, y: 0),
							endPoint: CGPoint(x: band.maxX, y: 0)
						))
						u += barberPeriod
					}
				}
				layer.fill(Path(rect), with: .linearGradient(
					barberLightGradient,
					startPoint: vertical.start,
					endPoint: vertical.end
				))
			}
		}

		/// Width of one light band, ramps included, in design points.
		nonisolated static let barberBandWidth: CGFloat = 23.6

		/// Opacity across one light band, sampled from prog_barber: an S-shaped ramp, a plateau, and the mirrored ramp.
		static let barberBandProfile: Gradient = {
			let ramp: [(CGFloat, Double)] = [(0, 0), (0.5, 0.05), (1.5, 0.22), (2.5, 0.45), (3.5, 0.69), (4.5, 0.88), (5.6, 1)]
			let leading = ramp.map { Gradient.Stop(color: .black.opacity($0.1), location: $0.0 / barberBandWidth) }
			let trailing = ramp.reversed().map { Gradient.Stop(color: .black.opacity($0.1), location: 1 - $0.0 / barberBandWidth) }
			return Gradient(stops: leading + trailing)
		}()

		/// Gradients built once from the sampled rows below, since the barber pole redraws every frame.
		static let fillPeakGradient = Gradient(stops: rows(fillPeak))
		static let fillTroughGradient = Gradient(stops: rows(fillTrough))
		static let barberDarkGradient = Gradient(stops: rows(barberDark))
		static let barberLightGradient = Gradient(stops: rows(barberLight))

		/// Period of the fill's ripple, in design points.
		nonisolated static let fillRipplePeriod: CGFloat = 16

		/// Blue fill down its 16 rows at the brightest column of the ripple, from prog_fill.
		static let fillPeak: [UInt32] = [
			0x001270,
			0x6784BB,
			0xB2D6F3,
			0xA2CAEE,
			0x90BDE8,
			0x7EB2E6,
			0x70AAE4,
			0x4794DD,
			0x529CE3,
			0x62A8EB,
			0x71B5F7,
			0x80C5FE,
			0x8CD3FE,
			0x92DAFE,
			0x8BD1FE,
			0x82C5FE
		]

		/// Blue fill down its 16 rows at the darkest column of the ripple, from prog_fill.
		static let fillTrough: [UInt32] = [
			0x00116C,
			0x5B7CB6,
			0x99C6ED,
			0x8DBCE7,
			0x7CAFE2,
			0x6EA6E0,
			0x639FDE,
			0x3987D6,
			0x428FDB,
			0x5099E3,
			0x5DA6F0,
			0x69B4F6,
			0x73C1F6,
			0x78C7F6,
			0x72BFF6,
			0x6AB4F6
		]

		/// Blue stripe of the barber pole, from prog_barber.
		static let barberDark: [UInt32] = [
			0x2264BF,
			0x3A8EE6,
			0x44A3F9,
			0x419FF6,
			0x3895F0,
			0x2F8CEC,
			0x2784EA,
			0x1F7DE7,
			0x2686EF,
			0x2E91FB,
			0x349CFE,
			0x38A5FE,
			0x3AAAFE,
			0x3AA9FE,
			0x38A4FE,
			0x37A2FE
		]

		/// Light band of the barber pole, from prog_barber.
		static let barberLight: [UInt32] = [
			0x8495C0,
			0xCBD4E6,
			0xECF3FA,
			0xE0EBF7,
			0xC9DDF1,
			0xAECFED,
			0x97C3EB,
			0x7EB7E7,
			0x95C6EF,
			0xABD6FB,
			0xBEE7FF,
			0xCBF5FF,
			0xD2FBFF,
			0xD1F9FF,
			0xCCF3FF,
			0xC9EFFF
		]
	}
}

/// One gradient stop per sampled pixel row, at each row's centre.
private func rows(_ colors: [UInt32]) -> [Gradient.Stop] {
	colors.enumerated().map { index, hex in
		.init(color: Color(artworkHex: hex), location: (CGFloat(index) + 0.5) / CGFloat(colors.count))
	}
}
