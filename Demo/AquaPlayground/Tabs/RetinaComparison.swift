import AquaForge
import SwiftUI

/// Original 1x bitmaps next to their vector redraws, at 1x and magnified 4x, one row per redrawn control.
/// Each column shows two states:
/// - radio, checkbox: off, then on
/// - slider knob: normal, then pressed
/// - pointed slider knob (with tick marks): normal, then pressed
/// - slider track: short, then long
/// - push button: regular, then default
/// - segments: first, then second selected
/// - search field: empty, then with its clear button
/// - traffic lights: at rest, then on rollover
/// - progress bar: half filled, then the barber pole
/// - spinner: first frame, then the next one
/// - resize grip: with its white square, then only its grooves
///
/// The titlebar is left out: both families draw the same gradient, and it has no original bitmap.
///
/// Wide controls are stacked rather than side by side.
struct RetinaComparison: View {
	/// Graphite or blue: the bitmap columns pick the matching artwork, as the vector ones recolour themselves.
	@Environment(\.aquaAppearance) private var appearance

	var body: some View {
		VStack(alignment: .leading, spacing: 14) {
			HStack(alignment: .bottom, spacing: 18) {
				RetinaComparisonColumn(title: "Bitmap radio") { isOn, scale in
					PixelatedBitmap(name: Bitmap.Radio.assetName(isOn: isOn, appearance: appearance), scale: scale)
				}
				RetinaComparisonColumn(title: "Vector radio") { isOn, scale in
					Vector.Radio(isOn: isOn, size: 18 * scale)
				}
			}
			HStack(alignment: .bottom, spacing: 18) {
				RetinaComparisonColumn(title: "Bitmap checkbox") { isOn, scale in
					PixelatedBitmap(name: Bitmap.Checkbox.assetName(isOn: isOn, appearance: appearance), scale: scale)
				}
				RetinaComparisonColumn(title: "Vector checkbox") { isOn, scale in
					Vector.CheckboxGlyph(isOn: isOn, size: 18 * scale)
				}
			}
			HStack(alignment: .bottom, spacing: 18) {
				RetinaComparisonColumn(title: "Bitmap slider knob") { pressed, scale in
					PixelatedBitmap(name: Bitmap.Slider.knobAssetName(pressed: pressed, appearance: appearance), size: 21, scale: scale)
				}
				RetinaComparisonColumn(title: "Vector slider knob") { pressed, scale in
					Vector.SliderKnob(pressed: pressed, size: 21 * scale)
				}
			}
			HStack(alignment: .bottom, spacing: 18) {
				RetinaComparisonColumn(title: "Bitmap pointed knob") { pressed, scale in
					PixelatedBitmap(name: Bitmap.Slider.knobAssetName(pressed: pressed, pointed: true, appearance: appearance), size: 19, height: 22, scale: scale)
				}
				RetinaComparisonColumn(title: "Vector pointed knob") { pressed, scale in
					Vector.PointedSliderKnob(pressed: pressed, size: 19 * scale)
				}
			}
			HStack(alignment: .bottom, spacing: 18) {
				RetinaComparisonColumn(title: "Bitmap resize grip") { groovesOnly, scale in
					PixelatedBitmap(name: groovesOnly ? "resize_grip_grooves" : "resize_grip", size: 15, scale: scale)
				}
				RetinaComparisonColumn(title: "Vector resize grip") { groovesOnly, scale in
					Vector.ResizeGrip(size: 15 * scale, showsBackground: !groovesOnly)
				}
			}
			VStack(alignment: .leading, spacing: 14) {
				RetinaComparisonColumn(title: "Bitmap slider track") { long, scale in
					PixelatedSliderTrack(width: long ? 48 : 24, scale: scale)
				}
				RetinaComparisonColumn(title: "Vector slider track") { long, scale in
					Vector.SliderTrack()
						.frame(width: (long ? 48 : 24) * scale, height: 5 * scale)
				}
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
				RetinaComparisonColumn(title: "Bitmap traffic lights") { hovering, scale in
					PixelatedTrafficLights(hovering: hovering, scale: scale)
				}
				RetinaComparisonColumn(title: "Vector traffic lights") { hovering, scale in
					VectorTrafficLightGlyphs(hovering: hovering, scale: scale)
				}
				RetinaComparisonColumn(title: "Bitmap progress bar") { barber, scale in
					PixelatedProgressBar(barber: barber, scale: scale)
				}
				RetinaComparisonColumn(title: "Vector progress bar") { barber, scale in
					VectorProgressBarArt(barber: barber, scale: scale)
				}
				RetinaComparisonColumn(title: "Bitmap spinner") { next, scale in
					SpinnerFrame(family: .bitmap, step: next ? 1 : 0, scale: scale)
				}
				RetinaComparisonColumn(title: "Vector spinner") { next, scale in
					SpinnerFrame(family: .vector, step: next ? 1 : 0, scale: scale)
				}
			}
		}
	}
}

#Preview {
	RetinaComparison().padding().background(Color(white: 0.93))
}
