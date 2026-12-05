// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "package",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Package", targets: ["Package"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/diagnostic", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/tagged",
            branch: "main"
        )
    ],
    targets: [
        .target(
            name: "Package",
            dependencies: [
                .product(name: "Tagged", package: "tagged")
            ],
            path: "Sources/Package"
        ),
        .testTarget(
            name: "Package Tests",
            dependencies: [
                .target(name: "Package"),
                .product(name: "Diagnostic Test Support", package: "diagnostic"),
            ],
            path: "Tests/Package Tests",
            resources: [.copy("Name domains.swift")]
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
