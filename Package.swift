// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "PassCrack",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
    ],
    products: [
        .library(
            name: "PassCrack",
            targets: ["PassCrack"],
        ),
    ],
    targets: [
        .binaryTarget(
            name: "PassCrackFFI",
            url: "https://github.com/VES1963/PassCrack/releases/download/1.0.6/PassCrackFFI.xcframework.zip",
            checksum: "58f7c2f56115c04d09e56949f8e7156654ef5260218b1dde389fcdf09658229d",
        ),
        .target(
            name: "PassCrack",
            dependencies: ["PassCrackFFI"]
        )
    ]
)
