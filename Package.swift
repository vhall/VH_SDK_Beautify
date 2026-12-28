// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "VH_Beautify",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(
            name: "VH_Beautify",
            targets: ["VH_Beautify"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "VHBeautifyKit",
            url: "https://github.com/vhall/VH_SDK_Beautify/releases/download/1.5.7/VHYunXCFrameworks/VHBeautifyKit.xcframework.zip",
            checksum: "V1cfa8cfd925112c3cf7e370e9210b0fc34e7d47c68b45878a9906b94d84804f2"
        ),
        .binaryTarget(
            name: "VHBFURender",
            url: "https://github.com/vhall/VH_SDK_Beautify/releases/download/1.5.7/VHYunXCFrameworks/VHBFURender.xcframework.zip",
            checksum: "9e5e6ebb0fd343a6afe907e857d413cc139d2cfcfbc8a13b188f1831235cac76"
        ),
        .binaryTarget(
            name: "FURenderKit",
            url: "https://github.com/vhall/VH_SDK_Beautify/releases/download/1.5.7/VHYunXCFrameworks/FURenderKit_nama/FURenderKit.xcframework.zip",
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

