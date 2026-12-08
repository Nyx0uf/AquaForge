import SwiftUI

/// The Compare tab: each control as a row, bitmap on the left and vector on the right,
/// followed by the magnified Retina comparison.
struct CompareTab: View {
	let model: DemoModel

	var body: some View {
		ScrollView {
			VStack(alignment: .leading, spacing: 22) {
				Grid(alignment: .topLeading, horizontalSpacing: 24, verticalSpacing: 14) {
					GridRow {
						Color.clear.gridCellUnsizedAxes([.horizontal, .vertical])
						ForEach(ControlFamily.allCases, id: \.self) { family in
							CompareHeader(title: family.title)
						}
					}
					ForEach(DemoControl.allCases, id: \.self) { control in
						Divider().gridCellColumns(3)
						GridRow {
							CompareHeader(title: control.title)
								.gridColumnAlignment(.trailing)
							ForEach(ControlFamily.allCases, id: \.self) { family in
								ControlDemo(control: control, family: family, model: model)
									.frame(maxWidth: .infinity, alignment: .leading)
							}
						}
					}
				}

				DemoSection("Retina test: radio, 1x and 4x") {
					RadioComparison()
				}
			}
			.padding(20)
		}
	}
}
