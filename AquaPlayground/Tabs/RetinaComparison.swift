import AquaKit
import SwiftUI

/// Original 1x bitmaps next to their vector redraws, at 1x and magnified 4x, one row per redrawn control.
/// Each column shows the control off then on (for the slider knob: normal then pressed; for the push
/// button: regular then default; for segments: first then second selected; for the search field: empty then with its clear button. Wide controls are stacked.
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
			HStack(alignment: .bottom, spacing: 18) {
				RetinaComparisonColumn(title: "Bitmap slider knob") { pressed, scale in
					PixelatedBitmap(name: Bitmap.Slider.knobAssetName(pressed: pressed), size: 21, scale: scale)
				}
				RetinaComparisonColumn(title: "Vector slider knob") { pressed, scale in
					Vector.SliderKnob(pressed: pressed, size: 21 * scale)
				}
			}
			VStack(alignment: .leading, spacing: 14) {
				RetinaComparisonColumn(title: "Bitmap push button") { isDefault, scale in
					PixelatedPushButton(isDefault: isDefault, scale: scale)
				}
				RetinaComparisonColumn(title: "Vector push button") { isDefault, scale in
					Vector.PushButtonGlyph(isDefault: isDefault)
						.frame(width: 48 * scale, height: 32 * scale)
				}
				RetinaComparisonColumn(title: "Bitmap segments") { secondSelected, scale in
					PixelatedSegments(secondSelected: secondSelected, scale: scale)
				}
				RetinaComparisonColumn(title: "Vector segments") { secondSelected, scale in
					VectorSegments(secondSelected: secondSelected, scale: scale)
				}
				RetinaComparisonColumn(title: "Bitmap search field") { showsCancel, scale in
					PixelatedSearchField(showsCancel: showsCancel, scale: scale)
				}
				RetinaComparisonColumn(title: "Vector search field") { showsCancel, scale in
					VectorSearchFieldArt(showsCancel: showsCancel, scale: scale)
				}
			}
		}
	}
}

#Preview {
	RetinaComparison().padding().background(Color(white: 0.93))
}
