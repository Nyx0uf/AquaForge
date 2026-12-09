import AquaForge
import SwiftUI

/// Rounded search field with its clear button, then a disabled one holding text.
struct SearchFieldDemo: View {
	let family: ControlFamily
	@Bindable var model: DemoModel

	var body: some View {
		switch family {
			case .bitmap:
				VStack(alignment: .leading, spacing: 8) {
					Bitmap.SearchField(text: $model.search).frame(width: 200)
					Bitmap.SearchField(text: .constant("Disabled")).frame(width: 200).disabled(true)
				}

			case .vector:
				VStack(alignment: .leading, spacing: 8) {
					Vector.SearchField(text: $model.search).frame(width: 200)
					Vector.SearchField(text: .constant("Disabled")).frame(width: 200).disabled(true)
				}
		}
	}
}
