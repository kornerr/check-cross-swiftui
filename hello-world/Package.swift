// swift-tools-version: 6.1
// This is a Skip (https://skip.dev) package.
import PackageDescription
import Foundation

let skipstones: [Target.PluginUsage] = ProcessInfo.processInfo.environment["SKIP_BUILD"] != nil
    ? [.plugin(name: "skipstone", package: "skip")]
    : []

let package = Package(
    name: "hello-world",
    defaultLocalization: "en",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "HelloWorld", type: .dynamic, targets: ["HelloWorld"]),
    ],
    dependencies: [
        .package(url: "https://source.skip.tools/skip.git", from: "1.9.4"),
        .package(url: "https://source.skip.tools/skip-ui.git", from: "1.0.0")
    ],
    targets: [
        .target(name: "HelloWorld", dependencies: [
            .product(name: "SkipUI", package: "skip-ui")
        ], resources: [.process("Resources")], plugins: skipstones),
        .testTarget(name: "HelloWorldTests", dependencies: [
            "HelloWorld",
            .product(name: "SkipTest", package: "skip")
        ], resources: [.process("Resources")], plugins: skipstones),
    ]
)
