import SwiftUI

extension Vector {
	/// Turns blue Aqua glass into Graphite glass.
	///
	/// Rather than a second set of palettes, a colour matrix maps each blue colour to its Graphite one. The matrices
	/// are least-squares fits over the opaque pixels of Snow Leopard's blue artwork and its Graphite twin (gamma-encoded
	/// sRGB, about 13/255 RMS error for the glass and 10/255 for the window buttons).
	enum Graphite {
		/// Which fit to use.
		enum Source {
			/// Fitted on the blue checkboxes, radios, push buttons, segments, slider knob and progress bar.
			case glass
			/// Fitted on the red close button: Graphite window buttons are the same grey whatever their colour.
			case windowButton
		}

		/// Adds the Graphite colour filter to `ctx` when `active`, so everything drawn into it afterwards is graphite.
		static func apply(to ctx: inout GraphicsContext, when active: Bool, source: Source = .glass) {
			guard active else {
				return
			}

			ctx.addFilter(.colorMatrix(matrix(for: source)))
		}

		/// Rows are output red, green and blue; columns weigh input red, green, blue, then add a bias.
		private static func matrix(for source: Source) -> ColorMatrix {
			let rows: [[Float]] = switch source {
				case .glass:
					[
						[0.2155, 0.4697, 0.2548, 0.0106],
						[0.1549, 0.4350, 0.3484, 0.0191],
						[0.1814, 0.2559, 0.5044, 0.0294]
					]

				case .windowButton:
					[
						[0.6269, -0.5583, 1.0165, -0.0652],
						[0.6119, -0.3237, 0.7636, -0.0286],
						[0.5582, -0.4709, 0.8933, 0.0486]
					]
			}
			var m = ColorMatrix()
			(m.r1, m.r2, m.r3, m.r5) = (rows[0][0], rows[0][1], rows[0][2], rows[0][3])
			(m.g1, m.g2, m.g3, m.g5) = (rows[1][0], rows[1][1], rows[1][2], rows[1][3])
			(m.b1, m.b2, m.b3, m.b5) = (rows[2][0], rows[2][1], rows[2][2], rows[2][3])
			return m
		}
	}
}
