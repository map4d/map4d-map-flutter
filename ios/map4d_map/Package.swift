// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "map4d_map",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "map4d-map", targets: ["map4d_map"]),
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/map4d/smartpolice-map-ios-sdk.git", from: "1.0.2"),
    ],
    targets: [
        .target(
            name: "map4d_map",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "SmartpoliceMaps", package: "smartpolice-map-ios-sdk"),
            ],
            cSettings: [
                .headerSearchPath("include/map4d_map"),
            ]
        ),
    ]
)
