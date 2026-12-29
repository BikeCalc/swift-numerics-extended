// swift-tools-version:6.4

import PackageDescription

let package: Package = .init(
    name: "swift-numerics-extended",
    defaultLocalization: "en",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "NumericsExtended",
            targets: [
                "NumericsExtended"
            ]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/apple/swift-numerics.git",
            from: "1.1.1"
        ),
        .package(
            url: "https://github.com/swiftlang/swift-docc-plugin.git",
            from: "1.5.0"
        ),
        .package(
            url: "https://github.com/swiftlang/swift-format.git",
            from: "603.0.0"
        ),
        .package(
            url: "https://github.com/xwu/DecimalAnnex.git",
            exact: "0.5.2",
            traits: []
        )
    ],
    targets: [
        .executableTarget(
            name: "NumericsExtendedBenchmarks",
            dependencies: [
                "NumericsExtended"
            ],
            path: "Tools/NumericsExtendedBenchmarks"
        ),
        .plugin(
            name: "NumericsExtendedBenchmarksPlugin",
            capability: .command(
                intent: .custom(
                    verb: "benchmark",
                    description: "Run and compare the benchmarks"
                ),
                permissions: [
                    .allowNetworkConnections(
                        scope: .all(),
                        reason: "Resolve dependencies while building benchmark revisions"
                    )
                ]
            )
        ),
        .plugin(
            name: "NumericsExtendedLinterPlugin",
            capability: .command(
                intent: .custom(
                    verb: "lint",
                    description: "Lint all Swift source files"
                )
            ),
            dependencies: [
                .product(
                    name: "swift-format",
                    package: "swift-format"
                )
            ]
        ),
        .target(
            name: "CoreNumericOperators"
        ),
        .target(
            name: "CoreNumericProtocols",
            dependencies: [
                "CoreNumericOperators"
            ]
        ),
        .target(
            name: "ExperimentalNumericConstants"
        ),
        .target(
            name: "ExperimentalNumericExpressions",
            dependencies: [
                "CoreNumericOperators",
                "CoreNumericProtocols",
                "ExperimentalNumericProtocols",
                "StandardNumericProtocols",
                "StandardNumericTypes"
            ]
        ),
        .target(
            name: "ExperimentalNumericProtocols",
            dependencies: [
                "CoreNumericProtocols",
                "StandardNumericProtocols"
            ]
        ),
        .target(
            name: "ExperimentalNumericTransformations",
            dependencies: [
                "CoreNumericProtocols",
                "ExperimentalNumericExpressions",
                "ExperimentalNumericProtocols",
                "StandardNumericTypes"
            ]
        ),
        .target(
            name: "ExperimentalNumericTypes",
            dependencies: [
                "CoreNumericOperators",
                "CoreNumericProtocols",
                "ExperimentalNumericProtocols",
                "StandardNumericProtocols",
                "StandardNumericTypes"
            ]
        ),
        .target(
            name: "ExternalNumericTypes",
            dependencies: [
                "CoreNumericProtocols",
                "ExperimentalNumericProtocols",
                "StandardNumericProtocols",
                .product(
                    name: "DecimalCore",
                    package: "DecimalAnnex"
                )
            ]
        ),
        .target(
            name: "NumericsExtended",
            dependencies: [
                "CoreNumericOperators",
                "CoreNumericProtocols",
                "ExperimentalNumericConstants",
                "ExperimentalNumericExpressions",
                "ExperimentalNumericProtocols",
                "ExperimentalNumericTransformations",
                "ExperimentalNumericTypes",
                "ExternalNumericTypes",
                "NumericsIntegration",
                "StandardNumericProtocols",
                "StandardNumericTypes"
            ]
        ),
        .target(
            name: "NumericsIntegration",
            dependencies: [
                "CoreNumericProtocols",
                .product(
                    name: "DecimalCore",
                    package: "DecimalAnnex"
                ),
                .product(
                    name: "Numerics",
                    package: "swift-numerics"
                )
            ]
        ),
        .target(
            name: "StandardNumericProtocols",
            dependencies: [
                "CoreNumericOperators",
                "CoreNumericProtocols"
            ]
        ),
        .target(
            name: "StandardNumericTypes",
            dependencies: [
                "CoreNumericProtocols",
                "ExperimentalNumericProtocols",
                "StandardNumericProtocols"
            ]
        ),
        .target(
            name: "NumericsExtendedTestSupport",
            dependencies: [
                "NumericsExtended"
            ],
            path: "Tests/NumericsExtendedTestSupport"
        ),
        .testTarget(
            name: "NumericsExtendedUnitTests",
            dependencies: [
                "ExperimentalNumericTransformations",
                "NumericsExtended",
                "NumericsExtendedTestSupport"
            ]
        ),
        .testTarget(
            name: "NumericsIntegrationTests",
            dependencies: [
                "NumericsExtended",
                "NumericsExtendedTestSupport",
                .product(
                    name: "Numerics",
                    package: "swift-numerics"
                )
            ]
        )
    ],
    swiftLanguageModes: [.v6]
)
