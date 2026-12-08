// swift-tools-version: 6.4
import PackageDescription

/// Reusable Snow Leopard Aqua controls for SwiftUI, independent of the AquaPlayground demo app.
let package = Package(
	name: "AquaForge",
	defaultLocalization: "en",
	platforms: [.macOS(.v26)],
	products: [
		.library(name: "AquaForge", targets: ["AquaForge"])
	],
	targets: [
		.target(
			name: "AquaForge",
			resources: [.process("Bitmap/Assets"), .process("Resources")],
			swiftSettings: [.enableUpcomingFeature("NonisolatedNonsendingByDefault")]
		)
	],
	swiftLanguageModes: [.v6]
)
