// swift-tools-version: 5.9
import Foundation
import PackageDescription

// Flutter loads this package through a symlink in its generated package directory.
let map4dMapPackagePath = URL(fileURLWithPath: #filePath)
    .resolvingSymlinksInPath()
    .deletingLastPathComponent()
    .appendingPathComponent("../map4d_map")
    .standardizedFileURL.path

let package = Package(
    name: "ipostmap_flutter",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "ipostmap-flutter", targets: ["ipostmap_flutter"]),
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(name: "map4d_map", path: map4dMapPackagePath),
    ],
    targets: [
        .target(
            name: "ipostmap_flutter",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "map4d-map", package: "map4d_map"),
            ]
        ),
    ]
)
