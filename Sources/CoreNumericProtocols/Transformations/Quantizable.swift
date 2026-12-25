// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

/// A type whose values can adopt the quantum of another value.
///
/// The quantum is the unit of the last represented place. For example, decimal values 1.2 and 1.20
/// have the same numeric value but different quanta, 0.1 and 0.01 respectively.
public protocol Quantizable {
    /// The value of one unit in the last represented place.
    var quantum: Self { get }

    /// Returns this value rounded to the quantum of another value.
    ///
    /// - Parameters:
    ///   - other: The value that supplies the result's quantum.
    ///   - rule: The rounding rule to apply when discarding digits.
    /// - Returns: The quantized value, according to the type's rules for unrepresentable results.
    func quantized(
        by other: Self,
        rounding rule: FloatingPointRoundingRule
    ) -> Self

    /// Returns whether this value and another value have the same quantum.
    ///
    /// - Parameter other: The value to compare with this value.
    /// - Returns: `true` if the values have the same quantum and `false` otherwise.
    func hasSameQuantum(as other: Self) -> Bool
}

extension Quantizable {
    /// Returns this value rounded to the nearest value with the specified quantum, breaking ties to even.
    ///
    /// - Parameter other: The value that supplies the result's quantum.
    /// - Returns: The quantized value, according to the type's rules for unrepresentable results.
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
