import SwiftUI

/// Renders one control's demo in the requested family.
struct ControlDemo: View {
	let control: DemoControl
	let family: ControlFamily
	let model: DemoModel

	var body: some View {
		switch control {
			case .trafficLights:
				TrafficLightsDemo(family: family, model: model)

			case .window:
				WindowDemo(family: family, model: model)

			case .pushButtons:
				PushButtonsDemo(family: family, model: model)

			case .checkboxes:
				CheckboxesDemo(family: family, model: model)

			case .radioButtons:
				RadioButtonsDemo(family: family, model: model)

			case .slider:
				SliderDemo(family: family, model: model)

			case .progress:
				ProgressDemo(family: family, model: model)

			case .segmentedControl:
				SegmentedControlDemo(family: family, model: model)

			case .searchField:
				SearchFieldDemo(family: family, model: model)

			case .resizeGrip:
				ResizeGripDemo(family: family)
		}
	}
}
