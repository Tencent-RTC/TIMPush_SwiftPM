// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "TIMPush_SwiftPM",
    platforms: [
        .iOS(.v10)
    ],
    products: [
        .library(name: "TIMPush_SwiftPM", targets: ["TIMPush_SwiftPM"])
    ],
    dependencies: [
        .package(url: "https://github.com/Tencent-RTC/Chat_SDK_SwiftPM.git", from: "9.1.7841")
    ],
    targets: [
        .binaryTarget(
            name: "TIMPush",
            url: "https://im.sdk.cloud.tencent.cn/download/plus/9.1.7840/TIMPush_9.1.7840.xcframework.zip",
            checksum: "e0aaa98a246c5aae329c0cbd87530cd884abc12eeb5bc057e6cf2caa8efad3d5"
        ),
        // binaryTarget 无法声明依赖，TIMPush 动态链接 ImSDK_Plus，
        // 因此通过该 wrapper target 把 IM SDK 一并带给使用方。
        .target(
            name: "TIMPush_SwiftPM",
            dependencies: [
                "TIMPush",
                .product(name: "TXIMSDK_Plus_iOS_XCFramework", package: "Chat_SDK_SwiftPM")
            ]
        )
    ]
)
