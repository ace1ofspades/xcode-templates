// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "NavigationHelper",
    platforms: [.iOS(.v15), .macOS(.v10_15)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "NavigationHelper",
            targets: ["NavigationHelper"]),
    ],
    dependencies: [
        .package(url: "https://github.com/kasketis/netfox", exact: Version("1.21.0")),
        .package(name:"AppConfiguration",path: "./AppConfiguration")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "NavigationHelper",
            dependencies: [
                "netfox",
                "AppConfiguration"
            ]),
        .testTarget(
            name: "NavigationHelperTests",
            dependencies: ["NavigationHelper"]
        ),
    ]
)
