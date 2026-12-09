import AppKit

/// Holds the hosting window weakly, so view state that refers to it does not form a cycle
/// (window → content view → hosting view → state → window) that keeps a closed window alive.
struct WeakWindow {
	/// The window, or `nil` once it has been deallocated.
	weak var window: NSWindow?
}
