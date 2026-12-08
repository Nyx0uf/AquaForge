import SwiftUI

extension Bitmap {
	/// Row of mutually exclusive segments; `selection` is the index of the selected one.
	public struct SegmentedControl: View {
		let segments: [String]
		@Binding var selection: Int

		public init(segments: [String], selection: Binding<Int>) {
			self.segments = segments
			self._selection = selection
		}

		public var body: some View {
			HStack(spacing: 0) {
				ForEach(segments.indices, id: \.self) { i in
					if i > 0 {
						Bitmap.image("seg_sep").interpolation(.none)
					}
					Button { selection = i } label: {
						Text(segments[i]).font(.system(size: 13))
					}
					.buttonStyle(SegmentStyle(position: position(of: i), selected: selection == i))
					.accessibilityAddTraits(selection == i ? .isSelected : [])
				}
			}
			.fixedSize()
			.accessibilityElement(children: .contain)
		}

		private func position(of i: Int) -> SegmentStyle.Position {
			if segments.count == 1 {
				return .only
			}
			if i == 0 {
				return .first
			}
			return i == segments.count - 1 ? .last : .middle
		}
	}
}
