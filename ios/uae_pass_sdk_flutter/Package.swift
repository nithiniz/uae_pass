
// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "uae_pass_sdk_flutter",

    platforms: [
        .iOS(.v15)
    ],

    products: [
        .library(
            name: "uae-pass-sdk-flutter",
            targets: ["uae_pass_sdk_flutter"]
        )
    ],

    dependencies: [
        // Flutter's Swift Package
        .package(
            name: "FlutterFramework",
            path: "../FlutterFramework"
        ),

        // Dependencies declared by the official UAE PASS podspec
        .package(
            url: "https://github.com/Alamofire/Alamofire.git",
            exact: "5.4.4"
        ),
        .package(
            url: "https://github.com/weichsel/ZIPFoundation.git",
            exact: "0.9.19"
        )
    ],

    targets: [
        // Latest official UAE PASS SDK
        .target(
            name: "UAEPassClient",
            dependencies: [
                .product(
                    name: "Alamofire",
                    package: "Alamofire"
                ),
                .product(
                    name: "ZIPFoundation",
                    package: "ZIPFoundation"
                )
            ],
            path: "Sources/UAEPassClient",
            resources: [
                .process("ViewControllers/UAEPassWebViewController.xib")
            ]
        ),

        // Flutter plugin bridge
        .target(
            name: "uae_pass_sdk_flutter",
            dependencies: [
                "UAEPassClient",
                .product(
                    name: "FlutterFramework",
                    package: "FlutterFramework"
                )
            ],
            path: "Sources/uae_pass_sdk_flutter"
        )
    ]
)
