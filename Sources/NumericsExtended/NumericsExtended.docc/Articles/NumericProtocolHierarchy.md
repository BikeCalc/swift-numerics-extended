# Numeric Protocol Hierarchy

Explore how Swift's numeric protocol hierarchy connects concrete numeric types and their protocol conformances.

## Overview

Swift's numeric protocols form several branches that converge on `Numeric`, including the floating-point,
signed-integer, and binary-integer hierarchies. Numerics Extended adds package-owned entry points to that structure:
`Decimal128` conforms to `DecimalFloatingPoint`, `Fraction<Int>` conforms to `Rational`, and `Roman` conforms to
`SymbolicInteger`.

`Fraction` also conditionally conforms to `SignedNumeric` when its `Term` conforms to `SignedInteger`.
`DecimalFloatingPoint`,`Rational` and `SymbolicInteger` incorporate additional Core Numeric Protocol requirements,
whereas standard-library protocols cannot be retroactively changed to refine those package protocols. Those orthogonal
Core requirements therefore remain outside this refinement hierarchy.

The diagram shows how these groups of numeric types fit into the protocol hierarchy.

- The label “Decimal” represents decimal floating-point types, which conform to `FloatingPoint` through
  `DecimalFloatingPoint`. These include `Decimal128`.
- `Double` represents binary floating-point types, which conform to `FloatingPoint` through `BinaryFloatingPoint`.
  These include `Float16`, `Float32`, `Float64`, and `Float80`, where available.
- `Int` represents signed integers, including `Int4`, `Int8`, `Int16`, `Int32`, `Int64`, and `Int128`.
- `UInt` represents unsigned integers, including `UInt4`, `UInt8`, `UInt16`, `UInt32`, `UInt64`, and `UInt128`.

```text
+-----------------------+ +-----------------------+ +-----------------------+              +-----------------------+ +-----------------------+              +-----------------------+
|     Fraction<Int>     | |        Decimal        | |        Double         |              |          Int          | |         UInt          |              |         Roman         |
+-----------+-----------+ +-----------+-----------+ +-----------+-----------+              +-----------+-----------+ +-----------+-----------+              +-----------+-----------+
            |                         |                         |                                      |                         |                                      |
            |                         |                         |                         +------------+----------->+<-----------+------------+                         |
            |                         |                         |                         |                         |                         |                         |
            |                         v                         v                         v                         v                         v                         v
            |             +-----------------------+ +-----------------------+ +-----------------------+ +-----------------------+ +-----------------------+ +-----------------------+
            |             | DecimalFloatingPoint  | |  BinaryFloatingPoint  | |     SignedInteger     | |   FixedWidthInteger   | |    UnsignedInteger    | |    SymbolicInteger    |
            |             +-----------+-----------+ +-----------+-----------+ +-----------+-----------+ +-----------+-----------+ +-----------+-----------+ +-----------+-----------+
            |                         |                         |                         |                         |                         |                         |
            |                         +----------->+<-----------+                         +------------------------>+<------------------------+                         |
            |                                      |                                      |                         |                                                   |
            |                                      v                                      |                         v                                                   |
            |                          +-----------------------+                          |             +-----------------------+                                       |
            |                          |     FloatingPoint     |                          |             |     BinaryInteger     |                                       |
            |                          +-----------+-----------+                          |             +-----------+-----------+                                       |
            |                                      |                                      |                         |                                                   |
            +------------------------------------->+<-------------------------------------+                         |                                                   |
            |                                      |                                                                |                                                   |
            v                                      v                                                                |                                                   |
+-----------------------+              +-----------------------+                                                    |                                                   |
|       Rational        |              |     SignedNumeric     |                                                    |                                                   |
+-----------+-----------+              +-----------+-----------+                                                    |                                                   |
            |                                      |                                                                |                                                   |
            +------------------------------------->+------------------------------->+<------------------------------+<--------------------------------------------------+
                                                                                    |
                                                                                    v
                                                                        +-----------------------+
                                                                        |        Numeric        |
                                                                        +-----------+-----------+
                                                                                    |
                                                                                    v
                                                                        +-----------------------+
                                                                        |  AdditiveArithmetic   |
                                                                        +-----------+-----------+
                                                                                    |
                                                                                    v
                                                                        +-----------------------+
                                                                        |       Equatable       |
                                                                        +-----------------------+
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

Read each arrow downward from a type or group of types to a protocol or from a refining protocol to one of its
requirements. Arrowheads at junctions clarify the direction of converging paths, while vertical placement minimizes line
length and crossings rather than expressing semantic tiers. The diagram gives `Fraction`'s conditional `SignedNumeric` path
no separate visual style and omits nonnumeric requirements such as literal conversion and hashing.
