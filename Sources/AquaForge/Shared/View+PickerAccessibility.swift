import SwiftUI

extension View {
	/// Presents a row of option buttons to accessibility as a standard `Picker` of `style`, so VoiceOver announces
	/// a radio group or segmented control with its options and selection, and can change it. The Aqua artwork is
	/// only drawn.
	@_spi(Bitmap) public func pickerAccessibility<Style: PickerStyle>(options: [Text], selection: Binding<Int>, style: Style) -> some View {
		accessibilityRepresentation {
			Picker(selection: selection) {
				ForEach(options.indices, id: \.self) { i in
					options[i].tag(i)
				}
			} label: {
				EmptyView()
			}
			.pickerStyle(style)
			.labelsHidden()
		}
	}
}
