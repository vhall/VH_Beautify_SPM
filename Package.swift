// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "VH_Beautify",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(name: "VH_Beautify",targets: ["VH_Beautify"]),
        .library(name: "VHBeautifyKit",targets: ["VHBeautifyKit"]),
        .library(name: "VHBFURender",targets: ["VHBFURender"]),
        .library(name: "FURenderKit",targets: ["FURenderKit"])
    ],
    targets: [
        .binaryTarget(
            name: "VHBeautifyKit",
            url: "https://github.com/vhall/VH_Beautify_SPM/releases/download/1.5.12/VHBeautifyKit.xcframework.zip",
            checksum: "61784ab27d34c743a2180f2224c886087c265a001a029fa76e0fa439d0db5ce8"
        ),
        .binaryTarget(
            name: "VHBFURender",
            url: "https://github.com/vhall/VH_Beautify_SPM/releases/download/1.5.12/VHBFURender.xcframework.zip",
            checksum: "2c6d09b1d35cbcb2c57725066cbbc05c510cce94fe8f68bc2b540767161b3299"
        ),
        .binaryTarget(
            name: "FURenderKit",
            url: "https://github.com/vhall/VH_Beautify_SPM/releases/download/1.5.11/FURenderKit.xcframework.zip",
            checksum: "bee519ac6cd04cc0313e842ae0de64a2ca76dbf6ce78d7ecab0a5f8cf75a800c"
        ),
        .target(
            name: "VH_Beautify",
            dependencies: [
                "VHBeautifyKit",
                "VHBFURender",
                "FURenderKit"
            ],
            path: "Sources/VH_Beautify",
            resources: [
                .copy("Resources/graphics"),
                .copy("Resources/model")
            ]
        )
    ]
)

