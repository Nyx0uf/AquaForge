import AquaKit
import SwiftUI

/// Original 1x bitmaps next to their vector redraws, at 1x and magnified 4x, one row per redrawn control.
struct RetinaComparison: View {
	var body: some View {
		VStack(alignment: .leading, spacing: 14) {
			HStack(alignment: .bottom, spacing: 18) {
				RetinaComparisonColumn(title: "Bitmap radio") { isOn, scale in
					PixelatedBitmap(name: Bitmap.Radio.assetName(isOn: isOn), scale: scale)
				}
				RetinaComparisonColumn(title: "Vector radio") { isOn, scale in
					Vector.Radio(isOn: isOn, size: 18 * scale)
				}
			}
			HStack(alignment: .bottom, spacing: 18) {
				RetinaComparisonColumn(title: "Bitmap checkbox") { isOn, scale in
					PixelatedBitmap(name: Bitmap.Checkbox.assetName(isOn: isOn), scale: scale)
				}
				RetinaComparisonColumn(title: "Vector checkbox") { isOn, scale in
					Vector.CheckboxGlyph(isOn: isOn, size: 18 * scale)
				}
			}
		}
	}
}

#Preview {
	RetinaComparison().padding().background(Color(white: 0.93))
}
