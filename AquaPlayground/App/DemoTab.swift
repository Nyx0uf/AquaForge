/// The demo window's tabs, in toolbar order.
enum DemoTab: Int, CaseIterable {
	case bitmap
	case vector
	case compare
	case retina

	/// Label shown in the toolbar's segmented control.
	var title: String {
		switch self {
			case .bitmap:
				"Bitmap"

			case .vector:
				"Vector"

			case .compare:
				"Compare"

			case .retina:
				"Retina"
		}
	}
}
