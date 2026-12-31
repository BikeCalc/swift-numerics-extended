// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import NumericsExtended

// MARK: - Addable

package func genericAdditionEqual<Value>(
    _ lhs: inout Value,
    _ rhs: Value.Addend
)
where Value: Addable, Value.Sum == Value {
    lhs += rhs
}

// MARK: - ApproximatelyEquatable

package func genericApproximatelyEqual<Value>(
    _ lhs: Value,
    _ rhs: Value,
    absoluteTolerance: Value.AbsoluteTolerance,
    relativeTolerance: Value.RelativeTolerance
) -> Bool
where Value: ApproximatelyEquatable {
    return lhs.isApproximatelyEqual(
        to: rhs,
        absoluteTolerance: absoluteTolerance,
        relativeTolerance: relativeTolerance
    )
}

// MARK: - Comparable

package func genericIsLess<Value>(
    _ lhs: Value,
    _ rhs: Value
) -> Bool
where Value: Comparable {
    return lhs.isLess(than: rhs)
}

// MARK: - DecimalFloatingPoint

package func genericRadix<Value>(
    _ type: Value.Type
) -> Int
where Value: DecimalFloatingPoint {
    return type.radix
}

package func genericSignificandDigitCount<Value>(
    _ type: Value.Type
) -> Int
where Value: DecimalFloatingPoint {
    return type.significandDigitCount
}

package func genericSignificandWidth<Value>(
    _ value: Value
) -> Int
where Value: DecimalFloatingPoint {
    return value.significandWidth
}

// MARK: - Divisible

package func genericDivisionEqual<Value>(
    _ lhs: inout Value,
    _ rhs: Value.Divisor
)
where Value: Divisible, Value.Quotient == Value {
    lhs /= rhs
}

package func genericRemainderEqual<Value>(
    _ lhs: inout Value,
    _ rhs: Value.RemainderDivisor
)
where Value: Divisible, Value.Remainder == Value {
    lhs %= rhs
}

// MARK: - Equatable

package func genericIsEqual<Value>(
    _ lhs: Value,
    _ rhs: Value
) -> Bool
where Value: Equatable {
    return lhs.isEqual(to: rhs)
}

// MARK: - Invertible

package func genericReciprocal<Value>(_ value: Value) -> Value.Reciprocal?
where Value: Invertible {
    return value.reciprocal
}

package func genericIsInvertible<Value>(_ value: Value) -> Bool
where Value: Invertible {
    return value.isInvertible
}

// MARK: - Multipliable

package func genericMultiplicationEqual<Value>(
    _ lhs: inout Value,
    _ rhs: Value.Multiplier
)
where Value: Multipliable, Value.Product == Value {
    lhs *= rhs
}

// MARK: - Negateable

package func genericNegate<Value>(_ value: inout Value)
where Value: Negateable {
    value.negate()
}

// MARK: - Quantizable

package func genericQuantized<Value>(
    _ value: Value,
    by other: Value
) -> Value
where Value: Quantizable {
    return value.quantized(by: other)
}

package func genericQuantize<Value>(
    _ value: inout Value,
    by other: Value
)
where Value: Quantizable {
    value.quantize(by: other)
}

package func genericQuantize<Value>(
    _ value: inout Value,
    by other: Value,
    rounding rule: FloatingPointRoundingRule
)
where Value: Quantizable {
    value.quantize(by: other, rounding: rule)
}

// MARK: - RepresentableByZero

package func genericZero<Value>() -> Value
where Value: RepresentableByZero {
    return .zero
}

package func genericIsZero<Value>(_ value: Value) -> Bool
where Value: Equatable, Value: RepresentableByZero {
    return value.isZero
}

// MARK: - Sendable

package func genericTransfer<Value>(_ value: Value) async -> Value
where Value: Sendable {
    return await Task.detached { value }.value
}

// MARK: - Subtractable

package func genericSubtractionEqual<Value>(
    _ lhs: inout Value,
    _ rhs: Value.Subtrahend
)
where Value: Subtractable, Value.Difference == Value {
    lhs -= rhs
}
