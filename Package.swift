// swift-tools-version:6.1
import PackageDescription

let package = Package(
    name: "VaultSDK",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        // Products define the executables and libraries a package produces, and make them visible to other packages.
        .library(
            name: "VaultSDK",
            targets: ["VaultSDKWithDeps"])
    ],
    dependencies: [
        .package(url: "https://github.com/verygoodsecurity/vgs-show-ios.git", exact: "1.1.4")
    ],
    targets: [
        .target(
            name: "VaultSDKWithDeps",
            dependencies: [
                "VaultSDK",
                .product(name: "VGSShowSDK", package: "vgs-show-ios"),
            ]
        ),
        .binaryTarget(
            name: "VaultSDK",
            url: "https://api.github.com/repos/Vault-Payment-Solutions/VaultSDK-Direct/releases/assets/848173126.zip",
            checksum: "8ea5c7409a70a4d2cfbad3a52c68ff22f5a2d5c39b2f4670d42a07aa2f6b9947"
        )
    ]
)

