// swift-tools-version: 5.10

import PackageDescription

let package = Package(
    name: "GameShelfCommon",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "GameShelfCommon",
            targets: ["GameShelfCommon"]
        )
    ],
    targets: [
        .target(
            name: "GameShelfCommon"
        ),
        .testTarget(
            name: "GameShelfCommonTests",
            dependencies: ["GameShelfCommon"]
        )
    ]
)
