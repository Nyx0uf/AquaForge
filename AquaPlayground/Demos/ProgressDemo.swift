import AquaKit
import SwiftUI

/// Determinate bar (follows the slider), then the barber pole and spinner while busy.
/// The spinner has no vector redraw yet, so the vector demo shows the bitmap one.
struct ProgressDemo: View {
	let family: ControlFamily
	let model: DemoModel

	var body: some View {
		switch family {
			case .bitmap:
				VStack(alignment: .leading, spacing: 10) {
					Bitmap.ProgressBar(value: model.volume)
					HStack(spacing: 12) {
						Bitmap.ProgressBar(value: model.busy ? nil : 1)
						if model.busy {
							Bitmap.Spinner()
						}
					}
					.frame(height: 32)
				}

			case .vector:
				VStack(alignment: .leading, spacing: 10) {
					Vector.ProgressBar(value: model.volume)
					HStack(spacing: 12) {
						Vector.ProgressBar(value: model.busy ? nil : 1)
						if model.busy {
							Bitmap.Spinner()
						}
					}
					.frame(height: 32)
				}
		}
	}
}
