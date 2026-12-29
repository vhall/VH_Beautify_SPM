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
            url: "https://github.com/vhall/VH_Beautify_SPM/releases/download/1.5.11/VHBeautifyKit.xcframework.zip",
            checksum: "d7a1dbd7e0d6a67b560354624e96265cc587f8584ab8134b1abe9359f647f1d5"
        ),
        .binaryTarget(
            name: "VHBFURender",
            url: "https://github.com/vhall/VH_Beautify_SPM/releases/download/1.5.11/VHBFURender.xcframework.zip",
            checksum: "8efbb9a60eb831b00bdf1b3dba404fbe70972430524d802a09ee8242e697e847"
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

