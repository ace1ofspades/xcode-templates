// swift-tools-version:5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription


let package = Package(
    name: "Networking",
    platforms: [.iOS(.v15), .macOS(.v10_15)],
    products: [
        .library(
            name: "Networking",
            targets: ["Networking"]),
    ],
    dependencies: [
        .package(url: "https://github.com/moozzyk/SignalR-Client-Swift", .upToNextMinor(from: "0.9.2")),
        .package(url: "https://github.com/Alamofire/Alamofire.git", exact:.init(stringLiteral: "5.10.2")),
        .package(url: "https://github.com/firebase/firebase-ios-sdk.git",  exact:.init(stringLiteral: "11.8.1")),
        .package(name: "Authentication", path: "./Authentication"),
    ],
    targets: [
        .target(
            name: "Networking",
            dependencies: [
                "Alamofire",
                "Authentication",
                .product(name: "SignalRClient", package: "SignalR-Client-Swift"),
                .product(name: "FirebaseAnalytics", package: "firebase-ios-sdk"),
            ]
            ),
        .testTarget(
            name: "NetworkingTests",
            dependencies: ["Networking"]),
    ]
)
