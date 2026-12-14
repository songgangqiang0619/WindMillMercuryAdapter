// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillMercuryAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "MercuryAdapter", targets: ["MercuryAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-spm.git", exact: "5.12.1"),
        .package(url: "https://github.com/bayescom/iOS_BayesSDK.git", exact: "5.0.1")
    ],
    targets: [
        .binaryTarget(name: "WindMillMercuryAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/36d006e58fba38512e75a8e528365289675a5b96dc7cbc682f7cf52c9019e8da/WindMillMercuryAdapter.xcframework.zip", checksum: "36d006e58fba38512e75a8e528365289675a5b96dc7cbc682f7cf52c9019e8da"),
        .target(name: "MercuryAdapterSupport", dependencies: [
            .target(name: "WindMillMercuryAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-spm"),
            .product(name: "MercurySDK", package: "ios_bayessdk")
        ])
    ]
)
