import AquaForge
import SwiftUI

/// A three-segment control, like a Finder view switcher, then a disabled one and one in an inactive window.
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
					Bitmap.SegmentedControl(segments: segments, selection: .constant(1))
						.environment(\.controlActiveState, .inactive)
				}

			case .vector:
				VStack(alignment: .leading, spacing: 8) {
					Vector.SegmentedControl(segments: segments, selection: $model.segment)
					Vector.SegmentedControl(segments: segments, selection: .constant(1)).disabled(true)
					Vector.SegmentedControl(segments: segments, selection: .constant(1))
						.environment(\.controlActiveState, .inactive)
				}
		}
	}
}
