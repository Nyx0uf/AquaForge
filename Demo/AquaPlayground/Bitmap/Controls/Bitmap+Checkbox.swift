@_spi(Bitmap) import AquaForge
import SwiftUI

extension Bitmap {
	/// Titled Aqua checkbox drawn from the original 18×18 bitmaps; toggles `isOn`.
	///
	/// `isMixed` shows a dash, and the caller owns it: a click toggles `isOn` but leaves the dash until the caller
	/// clears `isMixed`.
	struct Checkbox: View {
		/// The label next to the box.
		let title: Text
		@Binding var isOn: Bool
		/// Shows the dash for a partly selected set, whatever `isOn` is. The caller owns it: a click toggles `isOn`
		/// but leaves the dash until the caller clears `isMixed`, typically by watching `isOn` with `onChange(of:)`
		/// and setting every item in the set.
		var isMixed: Bool
		@Environment(\.isEnabled) private var isEnabled
		@Environment(\.aquaAppearance) private var appearance
		@Environment(\.controlActiveState) private var activeState

		/// Creates a checkbox whose title is looked up in the app's string table.
		init(title: LocalizedStringKey, isOn: Binding<Bool>, isMixed: Bool = false) {
			self.init(label: Text(title), isOn: isOn, isMixed: isMixed)
		}

		/// Creates a checkbox that shows `title` as is, without localization.
		init<S: StringProtocol>(title: S, isOn: Binding<Bool>, isMixed: Bool = false) {
			self.init(label: Text(title), isOn: isOn, isMixed: isMixed)
		}

		private init(label: Text, isOn: Binding<Bool>, isMixed: Bool) {
			self.title = label
			self._isOn = isOn
			self.isMixed = isMixed
		}

		var body: some View {
			Button { isOn.toggle() } label: { title }
				.buttonStyle(GlyphRowStyle { isPressed in
					Bitmap.image(Self.assetName(
						isOn: isOn,
						isMixed: isMixed,
						isPressed: isPressed,
						isEnabled: isEnabled,
						isActive: activeState != .inactive,
						appearance: appearance
					))
					.interpolation(.none)
				})
				.checkboxAccessibility(isOn: isOn, isMixed: isMixed)
		}

		/// Name of the bundled 18×18 image for a checkbox state.
		/// - Parameter isActive: `false` in an inactive window, where a checked or mixed box loses its tint: clear glass
		///   with a dark mark, as the push button's default tint goes. This follows the cb_clear checked and mixed
		///   artwork, which nothing else explains, rather than a documented rule.
		static func assetName(
			isOn: Bool,
			isMixed: Bool = false,
			isPressed: Bool = false,
			isEnabled: Bool = true,
			isActive: Bool = true,
			appearance: AquaAppearance = .blue
		) -> String {
			let tint = !isActive ? "clear" : appearance == .graphite ? "graphite" : "blue"
			if !isEnabled {
				// `cb_clear_disabled+mixed` is derived from `cb_clear_active+mixed` at half opacity,
				// the rule the two original disabled images follow.
				let state = isMixed ? "mixed" : isOn ? "onchecked" : "off"
				return "cb_clear_disabled+\(state)"
			}
			if isMixed { return isPressed ? "cb_\(tint)_mixed+pressed" : "cb_\(tint)_active+mixed" }
			if isOn { return isPressed ? "cb_\(tint)_onchecked+pressed" : "cb_\(tint)_active+onchecked" }
			return isPressed ? "cb_clear_off+pressed" : "cb_clear_active+off"
		}
	}
}
