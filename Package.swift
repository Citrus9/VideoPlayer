// swift-tools-version:5.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "VideoPlayer",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "VideoPlayer",
            targets: ["VideoPlayer"]
        ),
    ],
    dependencies: [
//        .package(url: "https://github.com/wxxsw/GSPlayer.git", from: "0.2.29"),
        .package(
            url: "https://github.com/Citrus9/GSPlayer.git",
            branch: "my-changes"   // or "main" if you pushed there
        ),
        
    ],
    targets: [
        .target(
            name: "VideoPlayer",
            dependencies: ["GSPlayer"],
            path: "Sources"
        ),
    ]
)
