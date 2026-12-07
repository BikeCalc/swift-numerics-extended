# Numeric Protocol Hierarchy

Explore how Swift's numeric protocol hierarchy connects concrete numeric types and their protocol conformances.

## Overview

Swift's numeric protocols form several branches that converge on `Numeric`, including the floating-point,
signed-integer, and binary-integer hierarchies. Numerics Extended adds package-owned entry points to that structure:
`Fraction<Int>` conforms to `Rational`, while `Roman` conforms to `SymbolicInteger`.

`Fraction` also conditionally conforms to `SignedNumeric` when its `Term` conforms to `SignedInteger`. `Rational` and
`SymbolicInteger` incorporate additional Core Numeric Protocol requirements, whereas standard-library protocols cannot
be retroactively changed to refine those package protocols. Those orthogonal Core requirements therefore remain outside
this refinement hierarchy.

`Double`, `Int`, and `UInt` represent these standard-library types, which follow their respective protocol paths:

- Floating-point: `Float16`, `Float32`, `Float64`, and `Float80`, where available.
- Signed integers: `Int`, `Int8`, `Int16`, `Int32`, `Int64`, and `Int128`.
- Unsigned integers: `UInt`, `UInt8`, `UInt16`, `UInt32`, `UInt64`, and `UInt128`.

```text
+---------------------+ +---------------------+ +---------------------+             +---------------------+ +---------------------+             +---------------------+
|    Fraction<Int>    | |     Decimal128      | |       Double        |             |         Int         | |        UInt         |             |        Roman        |
+----------+----------+ +----------+----------+ +----------+----------+             +----------+----------+ +----------+----------+             +----------+----------+
           |                       |                       |                                   |                       |                                   |
           |                       |                       |                       +-----------+---------->+<----------+-----------+                       |
           |                       |                       |                       |                       |                       |                       |
           |                       |                       v                       v                       v                       v                       v
           |                       |            +---------------------+ +---------------------+ +---------------------+ +---------------------+ +---------------------+
           |                       |            | BinaryFloatingPoint | |    SignedInteger    | |  FixedWidthInteger  | |   UnsignedInteger   | |   SymbolicInteger   |
           |                       |            +----------+----------+ +----------+----------+ +----------+----------+ +----------+----------+ +----------+----------+
           |                       |                       |                       |                       |                       |                       |
           |                       +---------->+<----------+                       +---------------------->+<----------------------+                       |
           |                                   |                                   |                       |                                               |
           |                                   v                                   |                       v                                               |
           |                        +---------------------+                        |            +---------------------+                                    |
           |                        |    FloatingPoint    |                        |            |    BinaryInteger    |                                    |
           |                        +----------+----------+                        |            +----------+----------+                                    |
           |                                   |                                   |                       |                                               |
           +---------------------------------->+<----------------------------------+                       |                                               |
           |                                   |                                                           |                                               |
           v                                   v                                                           |                                               |
+---------------------+             +---------------------+                                                |                                               |
|      Rational       |             |    SignedNumeric    |                                                |                                               |
+----------+----------+             +----------+----------+                                                |                                               |
           |                                   |                                                           |                                               |
           +---------------------------------->+---------------------------->+<----------------------------+<----------------------------------------------+
                                                                             |
                                                                             v
                                                                  +---------------------+
                                                                  |       Numeric       |
                                                                  +----------+----------+
                                                                             |
                                                                             v
                                                                  +---------------------+
                                                                  | AdditiveArithmetic  |
                                                                  +----------+----------+
                                                                             |
                                                                             v
                                                                  +---------------------+
                                                                  |      Equatable      |
                                                                  +---------------------+
```

Swift Numerics extends `Double` with a conformance to `Real`, alongside its standard-library conformances.

```text
            +---------------------+
            |        Double       |
            +---------------------+
                       |
           +-----------+-----------+
           |                       |
           v                       v
+---------------------+ +---------------------+
| BinaryFloatingPoint | |         Real        |
+---------------------+ +---------------------+
           |                       |
           +<----------------------+-----------------------+
           |                       |                       |
           v                       v                       v
+---------------------+ +---------------------+ +---------------------+
|    FloatingPoint    | |   AlgebraicField    | |    RealFunctions    |
+---------------------+ +---------------------+ +---------------------+
           |                       |                       |
           +---------->+<----------+                       |
                       |                                   |
                       v                                   v
            +---------------------+             +---------------------+
            |    SignedNumeric    |             | ElementaryFunctions |
            +---------------------+             +---------------------+
                       |                                   |
                       v                                   |
            +---------------------+                        |
            |       Numeric       |                        |
            +---------------------+                        |
                       |                                   |
                       +---------------->+<----------------+
                                         |
                                         v
                              +---------------------+
                              |  AdditiveArithmetic |
                              +---------------------+
                                         |
                                         v
                              +---------------------+
                              |      Equatable      |
                              +---------------------+
```

`Complex<Double>` connects to the standard-library hierarchy through `AlgebraicField` and `ElementaryFunctions`.

```text
            +---------------------+
            |   Complex<Double>   |
            +---------------------+
                       |
           +-----------+-----------+
           |                       |
           v                       v
+---------------------+ +---------------------+
|   AlgebraicField    | | ElementaryFunctions |
+---------------------+ +---------------------+
           |                       |
           v                       |
+---------------------+            |
|    SignedNumeric    |            |
+---------------------+            |
           |                       |
           v                       |
+---------------------+            |
|       Numeric       |            |
+---------------------+            |
           |                       |
           +---------->+<----------+
                       |
                       v
            +---------------------+
            | AdditiveArithmetic  |
            +---------------------+
                       |
                       v
            +---------------------+
            |      Equatable      |
            +---------------------+
```

Read each arrow downward from a concrete type to a protocol or from a refining protocol to one of its requirements.
Arrowheads at junctions clarify the direction of converging paths, while vertical placement minimizes line length and
crossings rather than expressing semantic tiers. The diagram gives `Fraction`'s conditional `SignedNumeric` path no
separate visual style and omits nonnumeric requirements such as literal conversion and hashing.
