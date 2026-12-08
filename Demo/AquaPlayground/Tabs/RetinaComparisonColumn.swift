import SwiftUI

/// One family's glyphs for a control, off and on, at 1x and 4x.
struct RetinaComparisonColumn<Glyph: View>: View {
	let title: String
	/// Builds a glyph for a selection state and a scale factor.
	@ViewBuilder let glyph: (_ isOn: Bool, _ scale: CGFloat) -> Glyph

	var body: some View {
		VStack(alignment: .leading, spacing: 4) {
			Text(title).font(.system(size: 11))
			HStack(alignment: .bottom, spacing: 6) {
				glyph(false, 1)
				glyph(true, 1)
				glyph(false, 4)
				glyph(true, 4)
			}
		}
	}
}
