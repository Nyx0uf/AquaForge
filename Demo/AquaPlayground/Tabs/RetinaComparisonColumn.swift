import SwiftUI

/// One family's glyphs for a control in two states (off and on, normal and pressed, short and long…), at 1x and 4x.
struct RetinaComparisonColumn<Glyph: View>: View {
	let title: String
	/// Builds a glyph for the first (`false`) or second (`true`) state and a scale factor.
	@ViewBuilder let glyph: (_ secondState: Bool, _ scale: CGFloat) -> Glyph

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
