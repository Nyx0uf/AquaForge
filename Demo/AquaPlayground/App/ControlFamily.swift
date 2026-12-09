/// Which family a demo view renders: the demo's own `Bitmap.*` (original 1x artwork) or AquaForge's `Vector.*`
/// (redraws).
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
