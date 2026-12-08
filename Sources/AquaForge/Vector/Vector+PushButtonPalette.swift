import SwiftUI

extension Vector {
	/// Colours of one push button look, sampled from the 20×32 / 8×32 `push_*` slices.
	/// Colours use the artwork initializers so they reach the screen at the PNG's values.
	public struct PushButtonPalette: Sendable {
		/// Vertical body gradient, one stop per pixel row of the original (rows 5…23 below the rim).
		public var fill: [Gradient.Stop]
		/// Rim colour along the flat top edge.
		public var rimTop: Color
		/// Rim colour along the rounded ends; it fades out toward the bottom.
		public var rimSide: Color
		/// Shading toward the rounded ends, strongest at the rim.
		public var endShade: Color

		public init(fill: [Gradient.Stop], rimTop: Color, rimSide: Color, endShade: Color) {
			self.fill = fill
			self.rimTop = rimTop
			self.rimSide = rimSide
			self.endShade = endShade
		}

		/// Builds the body gradient from the sampled rows 5…23 of the 32-point frame.
		static func rows(_ colors: [UInt32], opacity: Double = 1) -> [Gradient.Stop] {
			colors.enumerated().map { index, hex in
				let y = 5.5 + CGFloat(index) - PushButtonGlyph.glassRect.minY
				return .init(color: Color(artworkHex: hex, opacity: opacity), location: y / PushButtonGlyph.glassRect.height)
			}
		}

		/// Regular button, from push_clear_Untagged: white with a grey waist.
		public static let clear = PushButtonPalette(
			fill: rows([
				0xFBFBFB,
				0xFFFEFF,
				0xFBFBFB,
				0xF7F7F7,
				0xF5F5F5,
				0xF3F3F3,
				0xEFEFEF,
				0xE5E6E5,
				0xE6E6E6,
				0xE9E9E9,
				0xEBEBEB,
				0xEEEEEE,
				0xF1F1F1,
				0xF4F4F4,
				0xF8F8F8,
				0xFFFEFF,
				0xFFFEFF,
				0xFFFEFF,
				0xFFFEFF
			]),
			rimTop: Color(artworkHex: 0x5B5B5B),
			rimSide: Color(artworkHex: 0x7E7E7E),
			endShade: Color.black.opacity(0.2)
		)

		/// Default button at rest, from push_blue_Untagged.
		public static let blue = PushButtonPalette(
			fill: rows([
				0xD4E6F9,
				0xD2E8FE,
				0xC9E4FD,
				0xC2E1FC,
				0xBEDEFB,
				0xBADBFB,
				0xA9D3F9,
				0x8CC5F8,
				0x8FC8F8,
				0x95CCFB,
				0x9BCFFC,
				0xA0D3FF,
				0xA8D7FF,
				0xAEDCFF,
				0xB5E1FF,
				0xBEE8FF,
				0xC8F2FF,
				0xD1FBFF,
				0xD9FEFF
			]),
			rimTop: Color(artworkHex: 0x3D47A5),
			rimSide: Color(artworkHex: 0x3259A2),
			endShade: Color(artworkHex: 0x2060C0, opacity: 0.32)
		)

		/// Default button at the darkest point of its pulse, from push_blue_pulsed.
		public static let pulsed = PushButtonPalette(
			fill: rows([
				0xC0D5EC,
				0xBDD7EF,
				0xB3D2EF,
				0xACCFEE,
				0xA5CBED,
				0xA2C9EC,
				0x8FBFE9,
				0x71AFE4,
				0x75B2E5,
				0x7BB6E8,
				0x81BAEA,
				0x88BEEC,
				0x90C2F0,
				0x96C8F4,
				0x9ECDF8,
				0xA7D5FE,
				0xB2DFFF,
				0xBCE8FF,
				0xC4F0FF
			]),
			rimTop: Color(artworkHex: 0x05198C),
			rimSide: Color(artworkHex: 0x1D4193),
			endShade: Color(artworkHex: 0x1050B0, opacity: 0.32)
		)

		/// Pressed button, from push_blue_pressed.
		public static let pressed = PushButtonPalette(
			fill: rows([
				0xB2C7E1,
				0xADC9E2,
				0xA2C4E2,
				0x99C0E1,
				0x93BBE0,
				0x8DBADF,
				0x7AAEDB,
				0x5C9ED4,
				0x5FA0D6,
				0x67A5D9,
				0x6DA8DA,
				0x75AEDE,
				0x7CB3E1,
				0x84B8E5,
				0x8BBDE9,
				0x95C6EF,
				0xA2D1F7,
				0xACDAF7,
				0xB4E2F7
			]),
			rimTop: Color(artworkHex: 0x05198C),
			rimSide: Color(artworkHex: 0x12398D),
			endShade: Color(artworkHex: 0x0040A0, opacity: 0.35)
		)

		/// Disabled button, from push_clear_disabled: flat grey, drawn at half opacity by the glyph.
		public static let disabled = PushButtonPalette(
			fill: rows([
				0x909090,
				0x919191,
				0x8F8F8F,
				0x8D8D8D,
				0x8C8C8C,
				0x8A8A8A,
				0x878787,
				0x838383,
				0x848484,
				0x858585,
				0x868686,
				0x878787,
				0x898989,
				0x8B8B8B,
				0x8E8E8E,
				0x919191,
				0x919191,
				0x919191,
				0x919191
			]),
			rimTop: Color(artworkHex: 0x313131),
			rimSide: Color(artworkHex: 0x3B3B3B),
			endShade: Color.black.opacity(0.05)
		)
	}
}
