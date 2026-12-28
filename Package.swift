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
            url: "https://你的下载地址/1.4.7/VHBeautifyKit.xcframework.zip",
            checksum: "VHBeautifyKit.zip 的 checksum"
        ),
        .binaryTarget(
            name: "VHBFURender",
            url: "https://你的下载地址/1.4.7/VHBFURender.xcframework.zip",
            checksum: "VHBFURender.zip 的 checksum"
        ),
        .binaryTarget(
            name: "FURenderKit",
            url: "https://你的下载地址/1.4.7/FURenderKit.xcframework.zip",
            checksum: "FURenderKit.zip 的 checksum"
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
//
//  Empty.swift
//  Pods
//
//  Created by Vhall on 2026/12/28.
//

