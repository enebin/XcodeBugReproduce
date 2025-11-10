// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "TestSPM",
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "TestSPM",
            targets: ["TestSPM"]),
    ],
    targets: [
        .binaryTarget(
            name: "TestFramework",
            path: "Framework/TestFramework.xcframework"),
        .target(
            name: "TestSPM",
            dependencies: ["TestFramework"]),
    ]
)
