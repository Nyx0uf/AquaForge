import SwiftUI

/// Shows the selected tab's content; the tabs are switched from `DemoToolbar`.
struct DemoTabContent: View {
	let model: DemoModel

	var body: some View {
		switch model.tab {
			case .bitmap:
				FamilyGallery(family: .bitmap, model: model)

			case .vector:
				FamilyGallery(family: .vector, model: model)

			case .compare:
				CompareTab(model: model)

			case .retina:
				RetinaTab()
		}
	}
}
