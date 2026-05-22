// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SharedDomain",
    platforms: [.iOS(.v15), .macOS(.v10_15)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "SharedDomain",
            targets: ["SharedDomain"]),
    ],
    dependencies: [
        .package(name:"Networking",path: "./Networking"),
        .package(name:"AppConfiguration",path: "./AppConfiguration"),
        .package(name:"UtilityHelper",path: "./UtilityHelper")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "SharedDomain",
            dependencies: [
                "Networking",
                "AppConfiguration",
                "UtilityHelper",
            ]
        ),
        .testTarget(
            name: "SharedDomainTests",
            dependencies: ["SharedDomain"]),
    ]
)
