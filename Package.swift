// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillMercuryAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "MercuryAdapter", targets: ["MercuryAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK.git", exact: "5.12.2"),
        .package(url: "https://github.com/bayescom/iOS_BayesSDK.git", exact: "5.0.2")
    ],
    targets: [
        .binaryTarget(name: "WindMillMercuryAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/82732b0268ae7a5467b91dd320a30986ff4ce37b0dac7e02cb86a57c89ef7a9b/WindMillMercuryAdapter.xcframework.zip", checksum: "82732b0268ae7a5467b91dd320a30986ff4ce37b0dac7e02cb86a57c89ef7a9b"),
        .target(name: "MercuryAdapterSupport", dependencies: [
            .target(name: "WindMillMercuryAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk"),
            .product(name: "MercurySDK", package: "ios_bayessdk")
        ])
    ]
)
