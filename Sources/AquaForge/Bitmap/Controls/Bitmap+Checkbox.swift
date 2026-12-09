import SwiftUI

extension Bitmap {
	/// Titled Aqua checkbox drawn from the original 18×18 bitmaps; toggles `isOn`.
	///
	/// `mixed` shows a dash, and the caller owns it: a click toggles `isOn` but leaves the dash until the caller
	/// clears `mixed`.
	public struct Checkbox: View {
		/// The label next to the box.
		let title: Text
		@Binding var isOn: Bool
		/// Shows the dash for a partly selected set, whatever `isOn` is. The caller owns it: a click toggles `isOn`
		/// but leaves the dash until the caller clears `mixed`, typically by watching `isOn` with `onChange(of:)`
		/// and setting every item in the set.
		var mixed: Bool
		@Environment(\.isEnabled) private var isEnabled
		@Environment(\.aquaAppearance) private var appearance
		@Environment(\.controlActiveState) private var activeState

		/// Creates a checkbox whose title is looked up in the app's string table.
		public init(title: LocalizedStringKey, isOn: Binding<Bool>, mixed: Bool = false) {
			self.init(label: Text(title), isOn: isOn, mixed: mixed)
		}

		/// Creates a checkbox that shows `title` as is, without localization.
		public init<S: StringProtocol>(title: S, isOn: Binding<Bool>, mixed: Bool = false) {
			self.init(label: Text(title), isOn: isOn, mixed: mixed)
		}

		private init(label: Text, isOn: Binding<Bool>, mixed: Bool) {
			self.title = label
			self._isOn = isOn
			self.mixed = mixed
		}

		public var body: some View {
			Button { isOn.toggle() } label: { title }
				.buttonStyle(GlyphRowStyle { pressed in
					Bitmap.image(Self.assetName(
						isOn: isOn,
						mixed: mixed,
						pressed: pressed,
						isEnabled: isEnabled,
						isActive: activeState != .inactive,
						appearance: appearance
					))
					.interpolation(.none)
				})
				.checkboxAccessibility(isOn: isOn, mixed: mixed)
		}

		/// Name of the bundled 18×18 image for a checkbox state.
		/// - Parameter isActive: `false` in an inactive window, where a checked or mixed box loses its tint: clear glass
		///   with a dark mark, as the push button's default tint goes. This follows the cb_clear checked and mixed
		///   artwork, which nothing else explains, rather than a documented rule.
		public static func assetName(
			isOn: Bool,
			mixed: Bool = false,
			pressed: Bool = false,
			isEnabled: Bool = true,
			isActive: Bool = true,
			appearance: AquaAppearance = .blue
		) -> String {
			let tint = !isActive ? "clear" : appearance == .graphite ? "graphite" : "blue"
			if !isEnabled {
				// `cb_clear_disabled+mixed` is derived from `cb_clear_active+mixed` at half opacity,
				// the rule the two original disabled images follow.
				let state = mixed ? "mixed" : isOn ? "onchecked" : "off"
				return "cb_clear_disabled+\(state)"
			}
			if mixed { return pressed ? "cb_\(tint)_mixed+pressed" : "cb_\(tint)_active+mixed" }
			if isOn { return pressed ? "cb_\(tint)_onchecked+pressed" : "cb_\(tint)_active+onchecked" }
			return pressed ? "cb_clear_off+pressed" : "cb_clear_active+off"
		}
	}
}
