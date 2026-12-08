/// Which AquaForge family a demo view renders: `Bitmap.*` (original 1x artwork) or `Vector.*` (redraws).
enum ControlFamily: CaseIterable {
	case bitmap
	case vector

	var title: String {
		switch self {
			case .bitmap:
				"10.6 Original"

			case .vector:
				"Vectorized"
		}
	}
}
