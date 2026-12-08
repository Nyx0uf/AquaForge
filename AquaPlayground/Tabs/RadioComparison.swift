import AquaKit
import SwiftUI

/// Side-by-side: original 1x bitmap vs vector redraw, at 1x and magnified 4x.
struct RadioComparison: View {
	var body: some View {
		HStack(alignment: .bottom, spacing: 18) {
			RadioComparisonColumn(title: "Bitmap") { isOn, scale in
				// Nearest-neighbor upscale shows what the 1x art looks like magnified.
				Bitmap.image(Bitmap.Radio.assetName(isOn: isOn))
					.resizable()
					.interpolation(.none)
					.frame(width: 18 * scale, height: 18 * scale)
			}
			RadioComparisonColumn(title: "Vector") { isOn, scale in
				Vector.Radio(isOn: isOn, size: 18 * scale)
			}
		}
	}
}

#Preview {
	RadioComparison().padding().background(Color(white: 0.93))
}
