/// Every control the demo shows, in display order. Galleries and the Compare tab iterate this list,
/// so a new control appears everywhere once it has a case and a demo view.
enum DemoControl: CaseIterable {
	case trafficLights
	case window
	case pushButtons
	case checkboxes
	case radioButtons
	case slider
	case progress
	case segmentedControl
	case searchField
	case resizeGrip

	var title: String {
		switch self {
			case .trafficLights:
				"Traffic Lights"

			case .window:
				"Window"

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

			case .resizeGrip:
				"Resize Grip"
		}
	}
}
