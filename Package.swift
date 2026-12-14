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
            checksum: "63303c2eec7892949162f76e87d78de6826603ae746a6de071455d9338a8f4a8",
        ),
        .target(
            name: "PassCrack",
            dependencies: ["PassCrackFFI"]
        )
    ]
)
