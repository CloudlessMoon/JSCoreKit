// swift-tools-version:6.4

import PackageDescription

let package = Package(
    name: "JSCoreKit",
    platforms: [
        .iOS(.v17),
        .macCatalyst(.v17),
    ],
    products: [
        .library(
            name: "JSCoreKit",
            targets: ["JSCoreKit"]
        ),
    ],
    targets: [
        .target(
            name: "JSCoreKitObjC",
            path: "Sources",
            exclude: ["Swift"],
            cSettings: [
                // 公开头都在 include/JSCoreKit/ 下，消费方按 <JSCoreKit/名> 引用；自己的 .m 仍按平铺名引头，靠这条搜索路径找到
                .headerSearchPath("include/JSCoreKit")
            ]
        ),
        .target(
            name: "JSCoreKit",
            dependencies: [
                .target(name: "JSCoreKitObjC")
            ],
            path: "Sources/Swift"
        ),
    ],
    swiftLanguageModes: [.v5]
)
