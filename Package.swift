// swift-tools-version:5.9
// hako-core 0.160.0, by devjah: the shared Rust core of Hako's apps, through its
// generated Swift. hako-core's script/release/publish.sh writes this file
// for each release; never edit it here.
//
//   .package(url: "https://github.com/dotvoz/hako-core-releases", from: "0.160.0")
//   .product(name: "HakoCore", package: "hako-core-releases")
import PackageDescription

let package = Package(
    name: "hako-core-releases",
    platforms: [.iOS("17.0"), .macCatalyst("17.0"), .macOS("13.0")],
    products: [
        .library(name: "HakoCore", targets: ["HakoCore"]),
    ],
    targets: [
        .binaryTarget(
            name: "HakoCoreFFI",
            url: "https://github.com/dotvoz/hako-core-releases/releases/download/v0.160.0/HakoCoreFFI.xcframework.zip",
            checksum: "6e87b137baaccb8d1c7ad3a92d7f5552a5ad3280123aaae64a1197f1ac840f53"
        ),
        .target(name: "HakoCore", dependencies: ["HakoCoreFFI"]),
    ]
)
