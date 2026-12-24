// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import NumericsExtended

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

// MARK: - RepresentableByZero

package func genericZero<Value>() -> Value
where Value: RepresentableByZero {
    return .zero
}
