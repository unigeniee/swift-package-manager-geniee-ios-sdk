// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "GenieeSDK",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "GNAdSDK",
            targets: ["GNAdSDKTarget"]
        )
    ],
    targets: [
        .target(
            name: "GNAdSDKTarget",
            dependencies: [
                "GNAdSDK",
                "KissXML",
                "Reachability"
            ],
            path: "Sources/GNAdSDKTarget",
            linkerSettings: [
                .linkedLibrary("xml2"),
                .linkedFramework("UIKit"),
                .linkedFramework("AdSupport"),
                .linkedFramework("WebKit"),
                .linkedFramework("MediaPlayer"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("AVKit"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("CoreTelephony"),
                .linkedFramework("SystemConfiguration"),
                .linkedFramework("StoreKit"),
                .linkedFramework("SafariServices"),
                .linkedFramework("AppTrackingTransparency")
            ]
        ),
        .target(
            name: "KissXML",
            dependencies: ["Clibxml2"],
            path: "Sources/KissXML",
            publicHeadersPath: ".",
            linkerSettings: [
                .linkedLibrary("xml2")
            ]
        ),
        .target(
            name: "Reachability",
            path: "Sources/Reachability",
            publicHeadersPath: ".",
            linkerSettings: [
                .linkedFramework("SystemConfiguration")
            ]
        ),
        .systemLibrary(
            name: "Clibxml2",
            path: "Sources/Clibxml2"
        ),
        .binaryTarget(
            name: "GNAdSDK",
            url: "https://github.com/unigeniee/swift-package-manager-geniee-ios-sdk/releases/download/8.4.3/GNAdSDK.8.4.3.zip",
            checksum: "48150ff0735b233f5f542c591b78ecc59a90a26c890e9884d4356bfbbd35a5c2"
        )
    ]
)
