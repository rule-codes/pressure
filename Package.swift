// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "pressure",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Pressure", targets: ["Pressure"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/quantity", branch: "main"),
        .package(url: "https://github.com/rule-codes/force", branch: "main"),
        .package(url: "https://github.com/rule-codes/space", branch: "main"),
    ],
    targets: [
        .target(
            name: "Pressure",
            dependencies: [
                .product(name: "Quantity", package: "quantity"),
                .product(name: "Force", package: "force"),
                .product(name: "Space", package: "space"),
            ]
        ),
        .testTarget(
            name: "Pressure Tests",
            dependencies: [
                .target(name: "Pressure")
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
