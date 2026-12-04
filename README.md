# hako-core releases

Binaries for Hako's apps, by devjah. hako-core is the logic Hako for
iPhone, iPad and Mac and Hako for Android share, written once in Rust; it is
built here from private source. This repository holds only what the apps
download: libraries, the generated Swift and Kotlin that call them, test
vectors and checksums.

Each release `vX.Y.Z` carries:

| Asset | What it is |
|---|---|
| `HakoCoreFFI.xcframework.zip` | Static libraries for iOS 17, the iOS simulator, Mac Catalyst 17 and macOS 13 (arm64 and x86_64), with the C module `HakoCoreFFI`. |
| `hako_core.swift` | The Swift that calls it. |
| `hako-core-android.zip` | `jniLibs/arm64-v8a` and `jniLibs/x86_64`: API 31, 16 KB pages. |
| `hako_core.kt` | The Kotlin that calls it, package `com.devjah.hako.core`, through JNA. |
| `hako-core-jvm.zip` | Host libraries for JVM unit tests, in JNA's resource directories: `darwin-aarch64`, `darwin-x86-64`, `linux-x86-64`. |
| `hako-core-golden.zip` | The test vectors the core replays. |
| `manifest.json` | The version, the source commit, the UniFFI version and each asset's SHA-256. |

## As a Swift package

From hako-core 0.48.0 on, each tag is also a Swift package: its root
`Package.swift` names that release's `HakoCoreFFI.xcframework.zip` by URL and
checksum, beside `Sources/HakoCore/hako_core.swift`. Depend on it by
version, so every package in an app resolves one `HakoCoreFFI`:

```swift
.package(url: "https://github.com/dotvoz/hako-core-releases", from: "0.48.0")
.product(name: "HakoCore", package: "hako-core-releases")
```

hako-core's release script writes both files for each release; they are
never edited here.

## Checking a release

Every asset downloads without credentials. Each one's SHA-256 must match
`manifest.json`; for the xcframework, that is also the `checksum` a Swift
package's `binaryTarget` names.

```sh
v=v0.2.0
base=https://github.com/dotvoz/hako-core-releases/releases/download/$v
curl -fsSLO "$base/manifest.json"
curl -fsSLO "$base/HakoCoreFFI.xcframework.zip"
shasum -a 256 HakoCoreFFI.xcframework.zip   # matches manifest.json
```
