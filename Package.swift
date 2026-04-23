// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "MarqueeShaderKit",
    platforms: [
        .macOS(.v15),
        .iOS(.v16),
        .tvOS(.v18)
    ],
    products: [
        .library(
            name: "MarqueeShaderKit",
            targets: ["MarqueeShaderKit"]
        ),
    ],
    targets: [
        .target(
            name: "MarqueeShaderKit",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        ),
        .testTarget(
            name: "MarqueeShaderKitTests",
            dependencies: ["MarqueeShaderKit"]
        ),
    ],
    swiftLanguageModes: [.v5]
)
