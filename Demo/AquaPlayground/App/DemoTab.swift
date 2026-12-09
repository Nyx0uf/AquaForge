/// The demo window's tabs, in toolbar order.
enum DemoTab: Int, CaseIterable {
	case bitmap
	case vector
	case compare
	case retina

	/// Label shown in the toolbar's native segmented control.
	var title: String {
		switch self {
			case .bitmap:
				"10.6 Originals"

			case .vector:
				"Vectorized"

			case .compare:
				"Side by Side"

			case .retina:
				"Retina Zoom"
		}
	}
}
