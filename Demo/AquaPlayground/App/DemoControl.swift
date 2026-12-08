/// Every control the demo shows, in display order. Galleries and the Compare tab iterate this list,
/// so a new control appears everywhere once it has a case and a demo view.
enum DemoControl: CaseIterable {
	case trafficLights
	case pushButtons
	case checkboxes
	case radioButtons
	case slider
	case progress
	case segmentedControl
	case searchField

	var title: String {
		switch self {
			case .trafficLights:
				"Traffic Lights"

			case .pushButtons:
				"Push Buttons"

			case .checkboxes:
				"Checkboxes"

			case .radioButtons:
				"Radio Buttons"

			case .slider:
				"Slider"

			case .progress:
				"Progress"

			case .segmentedControl:
				"Segmented Control"

			case .searchField:
				"Search Field"
		}
	}
}
