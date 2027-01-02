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
        .library(name: "GS1 General Specifications Standard Calendar", targets: ["GS1 General Specifications Standard Calendar"]),
        .library(name: "GS1 General Specifications Standard Decimal", targets: ["GS1 General Specifications Standard Decimal"]),
        .library(name: "GS1 General Specifications Standard Position", targets: ["GS1 General Specifications Standard Position"]),
        .library(name: "GS1 General Specifications Standard Test Support", targets: ["GS1 General Specifications Standard Test Support"]),
    ],
    traits: [
        .trait(name: "JSON", description: "GS1 General Specifications Standard JSON: each key as a JSON string, over json"),
        .trait(name: "Form", description: "GS1 General Specifications Standard Form: each key as a form value, over form"),
        .trait(name: "Calendar", description: "GS1 General Specifications Standard Calendar: the dates and times of element strings, over calendar"),
        .trait(name: "Decimal", description: "GS1 General Specifications Standard Decimal: the values with implied decimal positions, over decimal"),
        .trait(name: "Position", description: "GS1 General Specifications Standard Position: latitude and longitude, over angle and decimal"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/angle", branch: "main"),
        .package(url: "https://github.com/rule-codes/calendar", branch: "main", traits: ["Gregorian"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main"),
        .package(url: "https://github.com/rule-codes/decimal", branch: "main"),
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
        .target(
            name: "GS1 General Specifications Standard Calendar",
            dependencies: [
                .target(name: "GS1 General Specifications Standard"),
                .product(name: "Calendar Gregorian", package: "calendar", condition: .when(traits: ["Calendar"])),
            ]
        ),
        .target(
            name: "GS1 General Specifications Standard Decimal",
            dependencies: [
                .target(name: "GS1 General Specifications Standard"),
                .product(name: "Decimal", package: "decimal", condition: .when(traits: ["Decimal"])),
            ]
        ),
        .target(
            name: "GS1 General Specifications Standard Position",
            dependencies: [
                .target(name: "GS1 General Specifications Standard"),
                .product(name: "Angle", package: "angle", condition: .when(traits: ["Position"])),
                .product(name: "Decimal", package: "decimal", condition: .when(traits: ["Position"])),
            ]
        ),
        .target(
            name: "GS1 General Specifications Standard Test Support",
            dependencies: [
                .target(name: "GS1 General Specifications Standard")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "GS1 General Specifications Standard Tests",
            dependencies: [
                .target(name: "GS1 General Specifications Standard"),
                .target(name: "GS1 General Specifications Standard Test Support"),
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
        .testTarget(
            name: "GS1 General Specifications Standard Calendar Tests",
            dependencies: [
                .target(name: "GS1 General Specifications Standard"),
                .target(name: "GS1 General Specifications Standard Calendar"),
                .product(name: "Calendar Gregorian", package: "calendar", condition: .when(traits: ["Calendar"])),
            ]
        ),
        .testTarget(
            name: "GS1 General Specifications Standard Decimal Tests",
            dependencies: [
                .target(name: "GS1 General Specifications Standard"),
                .target(name: "GS1 General Specifications Standard Decimal"),
                .product(name: "Decimal", package: "decimal", condition: .when(traits: ["Decimal"])),
            ]
        ),
        .testTarget(
            name: "GS1 General Specifications Standard Position Tests",
            dependencies: [
                .target(name: "GS1 General Specifications Standard"),
                .target(name: "GS1 General Specifications Standard Position"),
                .product(name: "Angle", package: "angle", condition: .when(traits: ["Position"])),
                .product(name: "Decimal", package: "decimal", condition: .when(traits: ["Position"])),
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
