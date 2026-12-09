import Observation

/// State shared by the demo window's controls. Both families bind to the same values,
/// so a change in one tab shows in the others and the Compare tab stays in sync.
@MainActor
@Observable
final class DemoModel {
	/// The selected tab.
	var tab = DemoTab.bitmap
	var search = ""
	var shuffle = true
	var repeatAll = false
	/// Drives the close button's unsaved-document dot.
	var dirty = false
	var radio = 0
	/// Slider position, 0...1; also drives the determinate progress bar.
	var volume = 0.6
	/// Position of the slider with tick marks, 0...4 in whole steps, one per tick.
	var notch = 2.0
	var segment = 1
	/// Whether the barber pole and spinner are animating.
	var busy = true
	/// Draws the controls of both families, window chrome included, in Graphite instead of blue.
	var graphite = false
	/// Light, dark, or the system's appearance for the window around the controls.
	var colorScheme = DemoColorScheme.system
}
