// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "AirPodMute",
    platforms: [.macOS(.v14)],
    targets: [
        .executableTarget(
            name: "AirPodMute",
            path: "Sources/AirPodMute",
            swiftSettings: [.swiftLanguageMode(.v5)]
        )
    ]
)
