import AquaForge
import SwiftUI

/// A three-segment control, like a Finder view switcher.
struct SegmentedControlDemo: View {
	let family: ControlFamily
	@Bindable var model: DemoModel

	var body: some View {
		switch family {
			case .bitmap:
				Bitmap.SegmentedControl(segments: ["Icons", "List", "Columns"], selection: $model.segment)

			case .vector:
				Vector.SegmentedControl(segments: ["Icons", "List", "Columns"], selection: $model.segment)
		}
	}
}
