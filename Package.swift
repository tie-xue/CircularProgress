// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CircularProgress",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "CircularProgress",
            targets: ["CircularProgress"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/SnapKit/SnapKit.git", from: "5.6.0")
    ],
    targets: [
        .target(
            name: "CircularProgress",
            dependencies: ["SnapKit"]
        ),
        .testTarget(
            name: "CircularProgressTests",
            dependencies: ["CircularProgress"]
        ),
    ]
)
