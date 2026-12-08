import SwiftUI

extension Vector {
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

		public init(value: Double?, phase: CGFloat = 0) {
			self.value = value
			self.phase = phase
		}

		public var body: some View {
			Canvas { ctx, canvasSize in
				let s = canvasSize.height / 18
				ctx.scaleBy(x: s, y: s)
				let width = max(canvasSize.width / s, 2)
				Self.drawTrack(width: width, context: &ctx)
				let inner = CGRect(x: 1, y: 1, width: width - 2, height: 16)
				if let value {
					let filled = CGRect(x: inner.minX, y: inner.minY, width: inner.width * min(max(value, 0), 1), height: inner.height)
					ctx.fill(Path(filled), with: .linearGradient(
						Self.fillGradient,
						startPoint: CGPoint(x: 0, y: inner.minY),
						endPoint: CGPoint(x: 0, y: inner.maxY)
					))
				} else {
					Self.drawBarber(in: inner, phase: phase, context: &ctx)
				}
			}
			// Decorative: the control drawing this glyph describes itself to VoiceOver.
			.accessibilityHidden(true)
		}

		/// White track with a grey top edge, 1-point grey ends, and a translucent line underneath.
		static func drawTrack(width: CGFloat, context ctx: inout GraphicsContext) {
			let body = CGRect(x: 0, y: 0, width: width, height: 17)
			ctx.fill(Path(body), with: .linearGradient(
				Gradient(stops: [
					.init(color: Color(hex: 0xB0B0B0), location: 0.5 / 17),
					.init(color: Color(hex: 0xF5F5F5), location: 1.5 / 17),
					.init(color: Color(hex: 0xFEFEFE), location: 2.5 / 17),
					.init(color: .white, location: 3.5 / 17),
					.init(color: .white, location: 15.5 / 17),
					.init(color: Color(hex: 0xDBDBDB), location: 16.5 / 17)
				]),
				startPoint: CGPoint(x: 0, y: 0),
				endPoint: CGPoint(x: 0, y: 17)
			))
			let ends = Gradient(stops: [
				.init(color: Color(hex: 0xA5A5A5), location: 0.5 / 17),
				.init(color: Color(hex: 0xC8C8C8), location: 1.5 / 17),
				.init(color: Color(hex: 0xD8D8D8), location: 3 / 17),
				.init(color: Color(hex: 0xD8D8D8), location: 15.5 / 17),
				.init(color: Color(hex: 0xCCCCCC), location: 16.5 / 17)
			])
			for x in [0, width - 1] {
				ctx.fill(Path(CGRect(x: x, y: 0, width: 1, height: 17)), with: .linearGradient(
					ends,
					startPoint: CGPoint(x: 0, y: 0),
					endPoint: CGPoint(x: 0, y: 17)
				))
			}
			ctx.fill(Path(CGRect(x: 0, y: 17, width: width, height: 1)), with: .color(Color(hex: 0x939393, opacity: 0.5)))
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
				// Soft-edged band mask: one parallelogram per period, blurred to the original's 2-point ramps.
				layer.clipToLayer { mask in
					mask.addFilter(.blur(radius: 0.7))
					let lean: CGFloat = rect.height
					let bandWidth: CGFloat = 15
					var x = rect.minX + 6 + phase.truncatingRemainder(dividingBy: barberPeriod) - 2 * barberPeriod
					var bands = Path()
					while x < rect.maxX + barberPeriod {
						bands.move(to: CGPoint(x: x, y: rect.minY))
						bands.addLine(to: CGPoint(x: x + bandWidth, y: rect.minY))
						bands.addLine(to: CGPoint(x: x + bandWidth + lean, y: rect.maxY))
						bands.addLine(to: CGPoint(x: x + lean, y: rect.maxY))
						bands.closeSubpath()
						x += barberPeriod
					}
					mask.fill(bands, with: .color(.black))
				}
				layer.fill(Path(rect), with: .linearGradient(
					barberLightGradient,
					startPoint: vertical.start,
					endPoint: vertical.end
				))
			}
		}

		/// Gradients built once from the sampled rows below, since the barber pole redraws every frame.
		static let fillGradient = Gradient(stops: rows(fill))
		static let barberDarkGradient = Gradient(stops: rows(barberDark))
		static let barberLightGradient = Gradient(stops: rows(barberLight))

		/// Blue fill down its 16 rows, from prog_fill.
		static let fill: [UInt32] = [
			0x001270,
			0x6684BA,
			0xB0D4F3,
			0xA2C9ED,
			0x8EBCE8,
			0x7DB1E6,
			0x70AAE3,
			0x4693DC,
			0x519BE2,
			0x61A7EB,
			0x70B4F7,
			0x7FC4FD,
			0x8AD2FD,
			0x91D9FD,
			0x8AD0FD,
			0x80C4FD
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
		.init(color: Color(hex: hex), location: (CGFloat(index) + 0.5) / CGFloat(colors.count))
	}
}
