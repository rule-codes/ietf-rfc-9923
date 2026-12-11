// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ietf-rfc-9923",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IETF RFC 9923", targets: ["IETF RFC 9923"]),
        .library(name: "IETF RFC 9923 Test Support", targets: ["IETF RFC 9923 Test Support"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc", branch: "main")
    ],
    targets: [
        .target(
            name: "IETF RFC 9923",
            dependencies: [
                .product(name: "IETF RFC", package: "ietf-rfc")
            ]
        ),
        .target(
            name: "IETF RFC 9923 Test Support",
            dependencies: [
                .target(name: "IETF RFC 9923")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "IETF RFC 9923 Tests",
            dependencies: [
                .target(name: "IETF RFC 9923"),
                .target(name: "IETF RFC 9923 Test Support"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
