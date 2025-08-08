// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "MuesliApp",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(
            name: "MuesliApp",
            targets: ["MuesliApp"]
        )
    ],
    dependencies: [
        // Add any external dependencies here
    ],
    targets: [
        .executableTarget(
            name: "MuesliApp",
            dependencies: [],
            resources: [
                // Add any resource files here
            ]
        ),
        .testTarget(
            name: "MuesliAppTests",
            dependencies: ["MuesliApp"]
        )
    ]
)
