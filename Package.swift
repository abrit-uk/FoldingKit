// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "FoldingKitCore",
    platforms: [
        .iOS(.v18),
        .macOS(.v15)
    ],
    products: [
        .library(
            name: "FoldingKitCore",
            targets: ["FoldingKitCore"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/realm/SwiftLint.git", from: "0.62.1"),
        .package(url: "https://github.com/nicklockwood/SwiftFormat.git", from: "0.58.5"),
        .package(url: "https://github.com/gonzalezreal/swift-markdown-ui", from: "2.4.1")
    ],
    targets: [
        .target(
            name: "FoldingKitCore",
            dependencies: [
                .product(name: "MarkdownUI", package: "swift-markdown-ui")
            ],
            resources: [
                .process("Resources")
            ]
        ),
        .testTarget(
            name: "FoldingKitCoreTests",
            dependencies: ["FoldingKitCore"]
        )
    ]
)
