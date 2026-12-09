@_spi(Bitmap) import AquaForge
import SwiftUI

extension Bitmap {
	/// Row of mutually exclusive segments; `selection` is the index of the selected one.
	struct SegmentedControl: View {
		/// One label per segment, left to right.
		let segments: [Text]
		@Binding var selection: Int
		@Environment(\.isEnabled) private var isEnabled

		/// Creates a control whose segment titles are looked up in the app's string table.
		init(segments: [LocalizedStringKey], selection: Binding<Int>) {
			self.init(labels: segments.map { Text($0) }, selection: selection)
		}

		/// Creates a control that shows `segments` as is, without localization.
		init<S: StringProtocol>(segments: [S], selection: Binding<Int>) {
			self.init(labels: segments.map { Text($0) }, selection: selection)
		}

		private init(labels: [Text], selection: Binding<Int>) {
			self.segments = labels
			self._selection = selection
		}

		var body: some View {
			HStack(spacing: 0) {
				ForEach(segments.indices, id: \.self) { i in
					if i > 0 {
						Bitmap.image("seg_sep").interpolation(.none).opacity(isEnabled ? 1 : 0.5)
					}
					Button { selection = i } label: {
						segments[i].font(.system(size: 13))
					}
					.buttonStyle(SegmentStyle(position: position(of: i), selected: selection == i))
				}
			}
			.fixedSize()
			.pickerAccessibility(options: segments, selection: $selection, style: .segmented)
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
