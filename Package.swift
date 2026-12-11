// swift-tools-version: 5.9
import PackageDescription

let package = Package{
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
            url: "https://github.com/VES1963/PassCrack"
            checksum: "PASTE_THE_64_CHAR_HASH_HERE"
        ),
        .target(
            name: "PassCrack",
            dependencies: ["PassCrackFFI"]
        )
    ]
}