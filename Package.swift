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
            url: "https://github.com/VES1963/PassCrack/releases/download/1.0.5/PassCrackFFI.xcframework.zip",
            checksum: "b772e7c173bf96e4641305e86f1a9e58d81f86da3d94e07fd2624f90956a56cd",
        ),
        .target(
            name: "PassCrack",
            dependencies: ["PassCrackFFI"]
        )
    ]
)
