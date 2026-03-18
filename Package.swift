// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "CirclesNonSubSDK",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "CirclesNonSubSDK",
            targets: ["CirclesNonSubSDK"]
        ),
    ],
    targets: [
        .target(
            name: "CirclesNonSubSDK",
            dependencies: [
                "sgnonsubbrownfield",
                "hermesvm"
            ],
            path: "Sources/CirclesNonSubSDK"
        ),
        .binaryTarget(
            name: "sgnonsubbrownfield",
            path: "Frameworks/sgnonsubbrownfield.xcframework"
        ),
        .binaryTarget(
            name: "hermesvm",
            path: "Frameworks/hermesvm.xcframework"
        )
    ]
)
