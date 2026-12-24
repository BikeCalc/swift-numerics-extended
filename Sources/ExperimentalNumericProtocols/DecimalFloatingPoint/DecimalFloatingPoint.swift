// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import StandardNumericProtocols

/// A floating-point type that represents numbers in base ten.
///
/// Conforming types have a radix of 10. Equal values can have different quanta. For example, the last represented
/// decimal place in 1.2 is a tenth, while the last represented decimal place in 1.20 is a hundredth.
public protocol DecimalFloatingPoint: FloatingPoint {
    /// The value of one unit in the last represented decimal place.
    ///
    /// For finite values, the quantum is a positive power of ten, including for zero. The quantum of either
    /// infinity is positive infinity, and the quantum of a NaN is NaN.
    var quantum: Self { get }

    /// Returns this value rounded to the quantum of another value.
    ///
    /// - Parameters:
    ///   - other: The value that supplies the result's quantum.
    ///   - rule: The rounding rule to apply when discarding digits.
    /// - Returns: The quantized value, or NaN if the result cannot be represented at the requested quantum.
    func quantized(
        by other: Self,
        rounding rule: FloatingPointRoundingRule
    ) -> Self

    /// Returns whether this value and another value have the same quantum.
    ///
    /// - Parameter other: The value to compare with this value.
    /// - Returns: True for finite values with the same quantum, two infinities, or two NaNs.
    func hasSameQuantum(as other: Self) -> Bool
}

extension DecimalFloatingPoint {
    /// Returns this value rounded to the nearest value with the specified quantum, breaking ties to even.
    ///
    /// - Parameter other: The value that supplies the result's quantum.
    /// - Returns: The quantized value, or NaN if the result cannot be represented at the requested quantum.
    public func quantized(by other: Self) -> Self {
        return self.quantized(
            by: other,
            rounding: .toNearestOrEven
        )
    }

    /// Rounds this value to the nearest value with the specified quantum, breaking ties to even.
    ///
    /// - Parameter other: The value that supplies the result's quantum.
    public mutating func quantize(by other: Self) {
        self = self.quantized(by: other)
    }

    /// Rounds this value to the quantum of another value using the specified rounding rule.
    ///
    /// - Parameters:
    ///   - other: The value that supplies the result's quantum.
    ///   - rule: The rounding rule to apply when discarding digits.
    public mutating func quantize(
        by other: Self,
        rounding rule: FloatingPointRoundingRule
    ) {
        self = self.quantized(
            by: other,
            rounding: rule
        )
    }
}
