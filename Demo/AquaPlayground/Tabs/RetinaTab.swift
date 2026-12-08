import SwiftUI

/// The Retina tab: each redrawn control's original bitmap next to its vector redraw, at 1x and magnified 4x.
struct RetinaTab: View {
	var body: some View {
		ScrollView {
			RetinaComparison()
				.frame(maxWidth: .infinity, alignment: .leading)
				.padding(20)
		}
	}
}
