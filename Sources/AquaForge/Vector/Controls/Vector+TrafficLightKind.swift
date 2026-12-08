extension Vector {
	/// Which of the three window buttons a traffic light is.
	public enum TrafficLightKind: Sendable {
		/// Red, with a × on rollover and a dot for unsaved changes.
		case close
		/// Yellow, with a −.
		case minimize
		/// Green, with a +.
		case zoom
	}
}
