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
            url: "https://github.com/vhall/VH_Beautify_SPM/releases/download/1.5.13/VHBeautifyKit.xcframework.zip",
            checksum: "e3ea05d3efd25213445601fe2413db06eb981b83fccf8363ff4d6787abd12857"
        ),
        .binaryTarget(
            name: "VHBFURender",
            url: "https://github.com/vhall/VH_Beautify_SPM/releases/download/1.5.13/VHBFURender.xcframework.zip",
            checksum: "7e7a632d08ade54bedfa276c9dfa2368fdc895f1d5bb9c9c846905b0b4697177"
        ),
        .binaryTarget(
            name: "FURenderKit",
            url: "https://github.com/vhall/VH_Beautify_SPM/releases/download/1.5.13/FURenderKit.xcframework.zip",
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

