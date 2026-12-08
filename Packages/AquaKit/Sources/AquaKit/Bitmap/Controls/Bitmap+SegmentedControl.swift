import SwiftUI

extension Bitmap {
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
					if i > 0 { Bitmap.image("seg_sep").interpolation(.none) }
					Button { selection = i } label: {
						Text(segments[i]).font(.system(size: 13))
					}
					.buttonStyle(SegmentStyle(position: position(of: i), selected: selection == i))
				}
			}
			.fixedSize()
		}

		private func position(of i: Int) -> SegmentStyle.Position {
			i == 0 ? .first : (i == segments.count - 1 ? .last : .middle)
		}
	}
}
