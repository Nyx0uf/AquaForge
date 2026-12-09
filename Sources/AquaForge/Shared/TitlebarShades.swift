import SwiftUI

/// Greys of the titlebar gradient and its bottom edge, per appearance and key state.
enum TitlebarShades {
	/// Top and bottom colours of the titlebar gradient.
	static func gradient(active: Bool, dark: Bool) -> [Color] {
		switch (dark, active) {
			case (false, true):
				[Color(white: 0.91), Color(white: 0.75)]

			case (false, false):
				[Color(white: 0.96), Color(white: 0.87)]

			case (true, true):
				[Color(white: 0.31), Color(white: 0.19)]

			case (true, false):
				[Color(white: 0.24), Color(white: 0.18)]
		}
	}

	/// White level of the title text. An inactive window greys its title, as Snow Leopard does; the inactive
	/// levels are estimated by eye, not sampled from artwork.
	static func title(active: Bool, dark: Bool) -> CGFloat {
		switch (dark, active) {
			case (false, true):
				0.2

			case (false, false):
				0.5

			case (true, true):
				0.86

			case (true, false):
				0.55
		}
	}

	/// White level of the 1 pt line separating the titlebar from the content.
	static func bottomEdge(active: Bool, dark: Bool) -> CGFloat {
		switch (dark, active) {
			case (false, true):
				0.32

			case (false, false):
				0.6

			case (true, true):
				0.03

			case (true, false):
				0.07
		}
	}
}
