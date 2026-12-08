// swift-tools-version: 6.4
import PackageDescription

/// Reusable Snow Leopard Aqua controls for SwiftUI, independent of the AquaPlayground demo app.
let package = Package(
	name: "AquaKit",
	platforms: [.macOS(.v26)],
	products: [
		.library(name: "AquaKit", targets: ["AquaKit"])
	],
	targets: [
		.target(
			name: "AquaKit",
			resources: [.process("Bitmap/Assets")],
			swiftSettings: [.enableUpcomingFeature("NonisolatedNonsendingByDefault")]
		)
	],
	swiftLanguageModes: [.v6]
)
