import Observation

/// State shared by the demo window's controls.
@MainActor
@Observable
final class DemoModel {
	var search = ""
	var shuffle = true
	var repeatAll = false
	/// Drives the close button's unsaved-document dot.
	var dirty = false
	var radio = 0
	/// Slider position, 0...1; also drives the determinate progress bar.
	var volume = 0.6
	var segment = 1
	/// Whether the barber pole and spinner are animating.
	var busy = true
}
