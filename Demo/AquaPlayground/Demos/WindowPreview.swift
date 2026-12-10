import AquaForge
import SwiftUI

/// A small framed `Window` of one family, for `WindowDemo`.
struct WindowPreview: View {
	let family: ControlFamily
	/// Shows the unsaved-document dot in the close button.
	let dirty: Bool

	var body: some View {
		Group {
			switch family {
				case .bitmap:
					Bitmap.Window(title: "Untitled", isDirty: dirty) {
						Color.clear
					}

				case .vector:
					Aqua.Window(title: "Untitled", isDirty: dirty) {
						Color.clear
					}
			}
		}
		.frame(width: 260, height: 64)
		.overlay {
			Rectangle().strokeBorder(Color.black.opacity(0.25))
		}
	}
}
