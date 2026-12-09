import AquaForge
import SwiftUI

/// A three-segment control, like a Finder view switcher, then a disabled one.
struct SegmentedControlDemo: View {
	let family: ControlFamily
	@Bindable var model: DemoModel

	private let segments = ["Icons", "List", "Columns"]

	var body: some View {
		switch family {
			case .bitmap:
				VStack(alignment: .leading, spacing: 8) {
					Bitmap.SegmentedControl(segments: segments, selection: $model.segment)
					Bitmap.SegmentedControl(segments: segments, selection: .constant(1)).disabled(true)
				}

			case .vector:
				VStack(alignment: .leading, spacing: 8) {
					Vector.SegmentedControl(segments: segments, selection: $model.segment)
					Vector.SegmentedControl(segments: segments, selection: .constant(1)).disabled(true)
				}
		}
	}
}
