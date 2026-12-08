import SwiftUI

/// The Bitmap and Vector tabs: every control in one family, each under its caption.
struct FamilyGallery: View {
	let family: ControlFamily
	let model: DemoModel

	var body: some View {
		ScrollView {
			LazyVGrid(columns: [GridItem(.adaptive(minimum: 300), alignment: .topLeading)], alignment: .leading, spacing: 22) {
				ForEach(DemoControl.allCases, id: \.self) { control in
					DemoSection(control.title) {
						ControlDemo(control: control, family: family, model: model)
					}
					.frame(maxWidth: .infinity, alignment: .leading)
				}
			}
			.padding(20)
		}
	}
}
