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
            url: "https://github.com/VES1963/PassCrack/releases/download/1.0.4/PassCrackFFI.xcframework.zip",
            checksum: "7db0295b4819e73fa7ad15eaf6b07c28a6cad835e8b959fae037f92193a6cd71",
        ),
        .target(
            name: "PassCrack",
            dependencies: ["PassCrackFFI"]
        )
    ]
)
