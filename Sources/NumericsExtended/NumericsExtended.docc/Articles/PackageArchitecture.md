# Package Architecture

Understand how the targets in Numerics Extended are organized and how they depend on one another.

## Overview

Numerics Extended separates fundamental operators and protocols from standard-library conformances and experimental
APIs. Core operators and protocols form the foundation; the standard and experimental protocol layers build reusable
numeric behavior above them, and the type layers provide concrete conformances and implementations.

The package also contains command plugins, an executable benchmark target, and test targets. These targets support
development and validation without becoming part of the public library product.

## Package Tooling

The benchmarks plugin invokes the executable benchmark target, which depends on the public library. The linter plugin
invokes Swift Format. Both test targets depend on the public library and share generic helpers through
`NumericsExtendedTestSupport`. The integration tests also depend on Swift Numerics.

```text
NumericsExtendedBenchmarksPlugin
└─> invokes NumericsExtendedBenchmarks
    └─> depends on NumericsExtended

NumericsExtendedLinterPlugin
└─> invokes swift-format

NumericsExtendedTestSupport
└─> depends on NumericsExtended

NumericsExtendedUnitTests
└─> depends on NumericsExtended and NumericsExtendedTestSupport

NumericsIntegrationTests
└─> depends on Numerics, NumericsExtended, and NumericsExtendedTestSupport
```

## Library Targets

`NumericsExtended` collects every source target into the package's public library, while the individual targets preserve
those architectural boundaries internally.

```text
                                                                                                    +-------------------------------------+
                                                                                                    |          NumericsExtended           |
                                                                                                    +-------------------------------------+
                                                                                                                       |
                   +---------------------------------------+---------------------------------------+-------------------+-------------------+---------------------------------------+---------------------------------------+
                   |                                       |                                       |                                       |                                       |                                       |
                   v                                       v                                       v                                       v                                       v                                       v
+-------------------------------------+ +-------------------------------------+ +-------------------------------------+ +-------------------------------------+ +-------------------------------------+ +-------------------------------------+
|        ExternalNumericTypes         | | ExperimentalNumericTransformations  | |      ExperimentalNumericTypes       | |   ExperimentalNumericExpressions    | |    ExperimentalNumericConstants     | |         NumericsIntegration         |
+-------------------------------------+ +-------------------------------------+ +-------------------------------------+ +-------------------------------------+ +-------------------------------------+ +-------------------------------------+
                   |                                       |                                       |                                       |                                                                               |
                   |                                       |                                       +------------------>+<------------------+                                                                               |
                   |                                       |                                                           |                                                                                                   |
                   |                                       |                                                           v                                                                                                   |
                   |                                       |                                        +-------------------------------------+                                                                                |
                   |                                       |                                        |        StandardNumericTypes         |                                                                                |
                   |                                       |                                        +-------------------------------------+                                                                                |
                   |                                       |                                                           |                                                                                                   |
                   +-------------------------------------->+---------------------------->+<----------------------------+                                                                                                   |
                                                                                         |                                                                                                                                 |
                                                                                         v                                                                                                                                 |
                                                                      +-------------------------------------+                                                                                                              |
                                                                      |    ExperimentalNumericProtocols     |                                                                                                              |
                                                                      +-------------------------------------+                                                                                                              |
                                                                                         |                                                                                                                                 |
                                                                                         v                                                                                                                                 |
                                                                      +-------------------------------------+                                                                                                              |
                                                                      |      StandardNumericProtocols       |                                                                                                              |
                                                                      +-------------------------------------+                                                                                                              |
                                                                                         |                                                                                                                                 |
                                                                                         +--------------------------------------------------------------->+<---------------------------------------------------------------+
                                                                                                                                                          |
                                                                                                                                                          v
                                                                                                                                       +-------------------------------------+
                                                                                                                                       |        CoreNumericProtocols         |
                                                                                                                                       +-------------------------------------+
                                                                                                                                                          |
                                                                                                                                                          v
                                                                                                                                       +-------------------------------------+
                                                                                                                                       |        CoreNumericOperators         |
                                                                                                                                       +-------------------------------------+
```

Follow each arrow from a target to one of its direct dependencies. Some direct edges are omitted to keep the
routes readable, so the absence of an arrow does not prove that two targets are unrelated. Vertical placement keeps the
dependency flow clear rather than assigning targets to semantic tiers; consult the package manifest for the complete,
authoritative definitions.

## Numerics Integration

`NumericsIntegration` connects Swift Numerics types to the protocols in `CoreNumericProtocols`. It depends on that
target and the external `Numerics` and `DecimalCore` products. `NumericsExtended` depends on and re-exports
`NumericsIntegration`.

See <doc:NumericsIntegration> for setup, supported capabilities, and behavior.
