import AppKit

/// The demo window's appearance: the system's, or forced light or dark.
enum DemoColorScheme: Int, CaseIterable {
	case system
	case light
	case dark

	var title: String {
		switch self {
			case .system:
				"System"

			case .light:
				"Light"

			case .dark:
				"Dark"
		}
	}

	/// The app appearance to set; `nil` follows the system.
	var appearance: NSAppearance? {
		switch self {
			case .system:
				nil

			case .light:
				NSAppearance(named: .aqua)

			case .dark:
				NSAppearance(named: .darkAqua)
		}
	}
}
