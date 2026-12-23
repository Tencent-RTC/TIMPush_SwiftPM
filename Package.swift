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
        .package(url: "https://github.com/Tencent-RTC/Chat_SDK_SwiftPM.git", from: "9.2.7954")
    ],
    targets: [
        .binaryTarget(
            name: "TIMPush",
            url: "https://im.sdk.cloud.tencent.cn/download/plus/9.2.7959/TIMPush_9.2.7959.xcframework.zip",
            checksum: "0eb78c17fa57c71bccc91f614eeaeacd05842dadc82193612ca10973a82552ca"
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
