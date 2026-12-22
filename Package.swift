// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "AirPodMute",
    platforms: [.macOS(.v14)],
    dependencies: [
        .package(url: "https://github.com/sparkle-project/Sparkle", from: "2.6.0")
    ],
    targets: [
        .executableTarget(
            name: "AirPodMute",
            dependencies: [.product(name: "Sparkle", package: "Sparkle")],
            path: "Sources/AirPodMute",
            swiftSettings: [.swiftLanguageMode(.v5)],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-rpath", "-Xlinker", "@executable_path/../Frameworks"])]
        )
    ]
)
