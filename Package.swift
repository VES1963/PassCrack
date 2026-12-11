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
            url: "https://github.com/VES1963/PassCrack/releases/download/1.0.3/PassCrackFFI.xcframework.zip",
            checksum: "daa77c49dfc348752a98d32a63d0a9ad1f89040a193b01699bbefe1e4d1ae6d9",
        ),
        .target(
            name: "PassCrack",
            dependencies: ["PassCrackFFI"]
        )
    ]
)
