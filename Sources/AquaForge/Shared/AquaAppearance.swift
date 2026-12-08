/// The Aqua colour variant, as in Snow Leopard's System Preferences › Appearance.
///
/// Both families follow it: `Bitmap` draws Snow Leopard's own Graphite artwork, `Vector` recolours its blue glass.
public enum AquaAppearance: Sendable {
	/// The default blue glass.
	case blue
	/// Graphite: the coloured glass (default buttons, checked boxes, selected segments, knobs, progress, window
	/// buttons) turns a cool grey.
	case graphite
}
