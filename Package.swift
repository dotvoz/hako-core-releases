// swift-tools-version:5.9
// hako-core 0.246.0, by devjah: the shared Rust core of Hako's apps, through its
// generated Swift. hako-core's script/release/publish.sh writes this file
// for each release; never edit it here.
//
//   .package(url: "https://github.com/dotvoz/hako-core-releases", from: "0.246.0")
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
            url: "https://github.com/dotvoz/hako-core-releases/releases/download/v0.246.0/HakoCoreFFI.xcframework.zip",
            checksum: "a9ce46c75b5ac78cee8786f5829f8cdb3f616896e41f3752d580ca4d86b927d1"
        ),
        .target(name: "HakoCore", dependencies: ["HakoCoreFFI"]),
    ]
)
