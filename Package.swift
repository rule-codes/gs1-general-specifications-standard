// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "gs1-general-specifications-standard",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "GS1 General Specifications Standard", targets: ["GS1 General Specifications Standard"]),
        .library(name: "GS1 General Specifications Standard JSON", targets: ["GS1 General Specifications Standard JSON"]),
        .library(name: "GS1 General Specifications Standard Form", targets: ["GS1 General Specifications Standard Form"]),
    ],
    traits: [
        .trait(name: "JSON", description: "GS1 General Specifications Standard JSON: each key as a JSON string, over json"),
        .trait(name: "Form", description: "GS1 General Specifications Standard Form: each key as a form value, over form"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/coder", branch: "main"),
        .package(url: "https://github.com/rule-codes/form", branch: "main"),
        .package(url: "https://github.com/rule-codes/gs1-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/json", branch: "main"),
    ],
    targets: [
        .target(
            name: "GS1 General Specifications Standard",
            dependencies: [
                .product(name: "GS1", package: "gs1-publications")
            ]
        ),
        .target(
            name: "GS1 General Specifications Standard JSON",
            dependencies: [
                .target(name: "GS1 General Specifications Standard"),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["JSON"])),
                .product(name: "JSON", package: "json", condition: .when(traits: ["JSON"])),
            ]
        ),
        .target(
            name: "GS1 General Specifications Standard Form",
            dependencies: [
                .target(name: "GS1 General Specifications Standard"),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["Form"])),
                .product(name: "Form", package: "form", condition: .when(traits: ["Form"])),
            ]
        ),
        .testTarget(
            name: "GS1 General Specifications Standard Tests",
            dependencies: [
                .target(name: "GS1 General Specifications Standard")
            ]
        ),
        .testTarget(
            name: "GS1 General Specifications Standard JSON Tests",
            dependencies: [
                .target(name: "GS1 General Specifications Standard"),
                .target(name: "GS1 General Specifications Standard JSON"),
                .product(name: "JSON", package: "json", condition: .when(traits: ["JSON"])),
            ]
        ),
        .testTarget(
            name: "GS1 General Specifications Standard Form Tests",
            dependencies: [
                .target(name: "GS1 General Specifications Standard"),
                .target(name: "GS1 General Specifications Standard Form"),
                .product(name: "Form", package: "form", condition: .when(traits: ["Form"])),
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
