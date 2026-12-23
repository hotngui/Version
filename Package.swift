// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "Version",
    platforms: [.iOS(.v26), .macOS(.v26), .tvOS(.v26), .visionOS(.v26), .watchOS(.v26)],
    products: [.library(name: "Version", targets: ["Version"])],
    targets: [
        .target(
            name: "Version",
            swiftSettings: [
                .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
                .enableUpcomingFeature("InferIsolatedConformances")
            ]
        ),
        .testTarget(name: "VersionTests", dependencies: ["Version"])
    ]
)
