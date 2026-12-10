/// The demo window's tabs, in the order `DemoTabBox` shows them.
enum DemoTab: CaseIterable {
	case bitmap
	case vector
	case compare
	case retina

	/// Label shown in the tab switcher on `DemoTabBox`'s edge.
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
