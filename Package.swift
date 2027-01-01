// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "iso-9899",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [

        .library(
            name: "ISO 9899",
            targets: ["ISO 9899"]
        ),

        .library(
            name: "ISO 9899 String",
            targets: ["ISO 9899 String"]
        ),
    ],
    traits: [
        .trait(name: "String", description: "String integration: the target ISO 9899 String")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/iso-publications", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/error",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ownership",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/string", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/random", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [

        .target(
            name: "ISO 9899 Math Shims",
            dependencies: [],
            publicHeadersPath: "include"
        ),
        .target(
            name: "ISO 9899 Errno Shims",
            dependencies: [],
            publicHeadersPath: "include"
        ),
        .target(
            name: "ISO 9899 String Shims",
            dependencies: [],
            publicHeadersPath: "include"
        ),

        .target(
            name: "ISO 9899 Ctype Shims",
            dependencies: [],
            publicHeadersPath: "include"
        ),
        .target(
            name: "ISO 9899 Stdlib Shims",
            dependencies: [],
            publicHeadersPath: "include"
        ),
        .target(
            name: "ISO 9899 Stdio Shims",
            dependencies: [],
            publicHeadersPath: "include"
        ),

        .target(
            name: "ISO 9899",
            dependencies: [
                .product(name: "ISO", package: "iso-publications"),
                .target(name: "ISO 9899 Math Shims"),
                .target(name: "ISO 9899 Errno Shims"),
                .target(name: "ISO 9899 String Shims"),
                .target(name: "ISO 9899 Ctype Shims"),
                .target(name: "ISO 9899 Stdlib Shims"),
                .target(name: "ISO 9899 Stdio Shims"),
                .product(name: "Error", package: "error"),
                .product(name: "Ownership", package: "ownership"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "String", package: "string"),
            ]
        ),

        .target(
            name: "ISO 9899 String",
            dependencies: [
                .target(name: "ISO 9899"),
                .product(name: "String", package: "string", condition: .when(traits: ["String"])),
                .product(name: "String Standard Library Integration", package: "string", condition: .when(traits: ["String"])),
            ]
        ),

        .testTarget(
            name: "ISO 9899 String Tests",
            dependencies: [
                .target(name: "ISO 9899"),
                .target(name: "ISO 9899 String"),
                .product(name: "String", package: "string"),
                .product(name: "Random", package: "random", condition: .when(traits: ["String"])),
            ]
        ),

        .testTarget(
            name: "ISO 9899 Tests",
            dependencies: [
                .target(name: "ISO 9899"),
                .product(name: "String", package: "string"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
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
