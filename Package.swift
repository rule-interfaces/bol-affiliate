// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "bol-affiliate",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Bol Affiliate", targets: ["Bol Affiliate"]),
        .library(name: "Bol Affiliate HTTP Client", targets: ["Bol Affiliate HTTP Client"]),
        .library(name: "Bol Affiliate Test Support", targets: ["Bol Affiliate Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Bol Affiliate HTTP Client: bol's token, asked for with a client id and secret, over http-client"),
        .trait(name: "Generator", description: "Bol Affiliate Generator: writes the Generated folders from the pinned description"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/bol-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "JSON"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["IETF_RFC_3339", "Macros"]),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["IETF_RFC_3339", "Macros"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/clock", branch: "main"),
        .package(url: "https://github.com/rule-codes/gs1-general-specifications-standard", branch: "main", traits: ["Form", "JSON"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6749", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9207", branch: "main"),
        .package(url: "https://github.com/rule-codes/oauth", branch: "main"),
        .package(url: "https://github.com/rule-codes/time", branch: "main"),
    ],
    targets: [
        .target(
            name: "Bol Affiliate Types",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "GS1 General Specifications Standard", package: "gs1-general-specifications-standard"),
                .product(name: "GS1 General Specifications Standard JSON", package: "gs1-general-specifications-standard"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Bol", package: "bol-publications"),
            ]
        ),
        .target(
            name: "Bol Affiliate",
            dependencies: [
                .target(name: "Bol Affiliate Types"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "GS1 General Specifications Standard", package: "gs1-general-specifications-standard"),
                .product(name: "GS1 General Specifications Standard Form", package: "gs1-general-specifications-standard"),
                .product(name: "GS1 General Specifications Standard JSON", package: "gs1-general-specifications-standard"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "Bol", package: "bol-publications"),
            ]
        ),
        .target(
            name: "Bol Affiliate HTTP Client",
            dependencies: [
                .target(name: "Bol Affiliate"),
                .product(name: "Clock Concurrency", package: "clock", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 6749", package: "ietf-rfc-6749", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9207", package: "ietf-rfc-9207", condition: .when(traits: ["HTTPClient"])),
                .product(name: "OAuth", package: "oauth", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Bol Affiliate Test Support",
            dependencies: [
                .target(name: "Bol Affiliate")
            ]
        ),
        .executableTarget(
            name: "Bol Affiliate Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "Bol Affiliate Tests",
            dependencies: [
                .target(name: "Bol Affiliate"),
                .target(name: "Bol Affiliate HTTP Client"),
                .target(name: "Bol Affiliate Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "GS1 General Specifications Standard", package: "gs1-general-specifications-standard"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Clock Concurrency", package: "clock", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 6749", package: "ietf-rfc-6749", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Time", package: "time", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .testTarget(
            name: "Bol Affiliate Test Support Tests",
            dependencies: [
                .target(name: "Bol Affiliate"),
                .target(name: "Bol Affiliate Test Support"),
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
