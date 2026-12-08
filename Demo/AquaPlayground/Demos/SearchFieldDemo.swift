import AquaForge
import SwiftUI

/// Rounded search field with its clear button.
struct SearchFieldDemo: View {
	let family: ControlFamily
	@Bindable var model: DemoModel

	var body: some View {
		switch family {
			case .bitmap:
				Bitmap.SearchField(text: $model.search).frame(width: 200)

			case .vector:
				Vector.SearchField(text: $model.search).frame(width: 200)
		}
	}
}
