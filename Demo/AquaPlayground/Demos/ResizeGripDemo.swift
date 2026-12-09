import AquaForge
import SwiftUI

/// The resize grip with its own white square, then only its grooves, as in the demo window's corner.
struct ResizeGripDemo: View {
	let family: ControlFamily

	var body: some View {
		HStack(spacing: 24) {
			switch family {
				case .bitmap:
					Bitmap.ResizeGrip()
					Bitmap.ResizeGrip(showsBackground: false)

				case .vector:
					Vector.ResizeGrip()
					Vector.ResizeGrip(showsBackground: false)
			}
		}
	}
}
