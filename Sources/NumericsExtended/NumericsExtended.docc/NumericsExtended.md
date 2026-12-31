# ``NumericsExtended``

A Swift package that extends standard numeric types and adds experimental protocols, types, expressions and
transformations.

## Overview

Numerics Extended provides a layered set of numeric protocols and utilities for Swift. It includes core numeric
operators, core numeric protocols, extensions for standard library numeric protocols, standard numeric type
conformances, and experimental numeric constants. Experimental numeric protocols include `DecimalFloatingPoint`,
`InvertibleTransformation`, `MathematicalExpression`, `MathematicalConstant`, `MathematicalTransformation`,
`Rational`, and `SymbolicInteger`.
Experimental numeric types include `Decimal128`, `Fraction`, `Roman`, `Int4`, and `UInt4`.
Experimental numeric expressions include `Sum`, `Difference`, `Product`, `Quotient`, `Power`, `Pi`, `Phi`,
`NaN`, and `AnyMathematicalExpression`.
Experimental numeric transformations include `IdentityTransformation`, `LinearTransformation`, `AffineTransformation`,
and `InverseTransformation`.

Experimental APIs may evolve across major releases.

## Topics

### Start Here

- <doc:Installation>
- <doc:PackageArchitecture>
- <doc:NumericsIntegration>
- <doc:NumericProtocolHierarchy>

### Articles

- <doc:UnderstandingFourBitIntegers>
- <doc:UnderstandingRationalTypes>
- <doc:UnderstandingRomanNumerals>

### Operations

- ``/CoreNumericProtocols/Operatable``
- ``/CoreNumericProtocols/Addable``
- ``/CoreNumericProtocols/Subtractable``
- ``/CoreNumericProtocols/Multipliable``
- ``/CoreNumericProtocols/Divisible``
- ``/CoreNumericProtocols/Invertible``
- ``/CoreNumericProtocols/Negateable``
- ``/CoreNumericProtocols/Raisable``
- ``/CoreNumericProtocols/ReportableAsOverflow``

### Relations

- ``/CoreNumericProtocols/ApproximatelyEquatable``
- ``/CoreNumericProtocols/CanonicallyEquatable``

### Representations

- ``/CoreNumericProtocols/RepresentableByZero``
- ``/CoreNumericProtocols/RepresentableByMin``
- ``/CoreNumericProtocols/RepresentableByMax``
- ``/CoreNumericProtocols/RepresentableByInfinity``
- ``/CoreNumericProtocols/RepresentableByNaN``
- ``/CoreNumericProtocols/RepresentableBySignalingNaN``

### Transformations

- ``/CoreNumericProtocols/Canonicalizable``
- ``/CoreNumericProtocols/Quantizable``
- ``/CoreNumericProtocols/Roundable``
- ``/CoreNumericProtocols/Truncatable``

### Adjustments

- ``/CoreNumericProtocols/Increasable``
- ``/CoreNumericProtocols/Decreasable``

### Experimental Numeric Protocols

- ``/ExperimentalNumericProtocols/DecimalFloatingPoint``
- ``/ExperimentalNumericProtocols/MathematicalExpression``
- ``/ExperimentalNumericProtocols/MathematicalConstant``
- ``/ExperimentalNumericProtocols/MathematicalTransformation``
- ``/ExperimentalNumericProtocols/Rational``
- ``/ExperimentalNumericProtocols/SymbolicInteger``

### Experimental Numeric Types

- ``/ExternalNumericTypes/Decimal128``
- ``/ExperimentalNumericTypes/Fraction``
- ``/ExperimentalNumericTypes/Int4``
- ``/ExperimentalNumericTypes/UInt4``
- ``/ExperimentalNumericTypes/Roman``

### Experimental Numeric Expressions

- ``/ExperimentalNumericExpressions/Sum``
- ``/ExperimentalNumericExpressions/Difference``
- ``/ExperimentalNumericExpressions/Product``
- ``/ExperimentalNumericExpressions/Quotient``
- ``/ExperimentalNumericExpressions/Power``
- ``/ExperimentalNumericExpressions/Pi``
- ``/ExperimentalNumericExpressions/Phi``
- ``/ExperimentalNumericExpressions/NaN``
- ``/ExperimentalNumericExpressions/AnyMathematicalExpression``

### Experimental Numeric Transformations

- ``/ExperimentalNumericTransformations/IdentityTransformation``
- ``/ExperimentalNumericTransformations/LinearTransformation``
- ``/ExperimentalNumericTransformations/AffineTransformation``
- ``/ExperimentalNumericTransformations/InverseTransformation``
- ``/ExperimentalNumericTransformations/InvertibleTransformation``
- ``/ExperimentalNumericTransformations/ResolvableTransformation``
- ``/ExperimentalNumericTransformations/ResolvedTransformation``
- ``/ExperimentalNumericProtocols/Injectivity``
- ``/ExperimentalNumericProtocols/Linearity``
- ``/ExperimentalNumericProtocols/Monotonicity``

### Wrappers

- ``/CoreNumericProtocols/Canonicalized``
