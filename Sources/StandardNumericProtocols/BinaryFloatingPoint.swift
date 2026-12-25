// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols

extension BinaryFloatingPoint {
    /// Rounds to the requested approximate decimal precision using the specified rule.
    ///
    /// - Parameters:
    ///   - decimalPlace: The number of decimal places to retain.
    ///   - rule: The rounding rule used when digits must be discarded.
    /// - Returns: The rounded value, or this value when no adjustment is needed or it is nonfinite.
    private func rounded<DecimalPlace>(
        to decimalPlace: DecimalPlace,
        rule: FloatingPointRoundingRule
    ) -> Self
    where DecimalPlace: UnsignedInteger {
        // Split the power of ten into two factors so it need not fit in a single floating-point value.
        func scalingFactors() -> (shift: Self, scale: Self)? {
            // Sixteen is the smallest power of two that makes room for another factor of ten.
            let shiftFactor: Self = 16
            let maximumScaleBeforeMultiplication: Self = Self.greatestFiniteMagnitude / 10
            let spacing: Self = self.ulp
            var scale: Self = 1
            var shift: Self = 1
            var remaining: DecimalPlace = decimalPlace

            while remaining > 0 {
                // Move a factor of 16 from scale to shift before the next multiplication would overflow.
                if scale > maximumScaleBeforeMultiplication {
                    scale /= shiftFactor
                    shift *= shiftFactor
                }

                scale *= 10
                remaining -= 1

                // Stop if the decimal step, 1 / (shift * scale), is at most half an ULP.
                guard spacing * shift * scale < 2 else {
                    return nil
                }
            }

            return (
                shift: shift,
                scale: scale
            )
        }

        // Nonfinite values and whole numbers need no rounding. Bound the loop even for UInt.max.
        guard self.isFinite == true,
            decimalPlace < Self.maxDecimalPlaces,
            self.rounded(.towardZero) != self
        else {
            return self
        }
        guard let factors: (shift: Self, scale: Self) = scalingFactors() else {
            return self
        }

        // Undo the exact binary shift first so the final division rounds only once for tiny results.
        let scaled: Self = (self * factors.shift * factors.scale).rounded(rule)
        return scaled / factors.shift / factors.scale
    }
}

extension BinaryFloatingPoint
where Self: Roundable, Self.DecimalPlace: UnsignedInteger {
    /// Returns this instance rounded to the specified approximate decimal precision.
    ///
    /// This operation uses the type's native floating-point representation. Values that cannot be represented exactly
    /// may produce results that differ from exact decimal arithmetic.
    ///
    /// - Parameter decimalPlace: The number of decimal places.
    /// - Returns: This instance rounded.
    public func rounded(to decimalPlace: Self.DecimalPlace) -> Self {
        return self.rounded(
            to: decimalPlace,
            rule: .toNearestOrAwayFromZero
        )
    }
}

extension BinaryFloatingPoint
where Self: Truncatable, Self.DecimalPlace: UnsignedInteger {
    /// Returns this instance truncated to the specified approximate decimal precision.
    ///
    /// This operation uses the type's native floating-point representation. Values that cannot be represented exactly
    /// may produce results that differ from exact decimal arithmetic.
    ///
    /// - Parameter decimalPlace: The number of decimal places.
    /// - Returns: This instance truncated.
    public func truncated(to decimalPlace: Self.DecimalPlace) -> Self {
        return self.rounded(
            to: decimalPlace,
            rule: .towardZero
        )
    }
}
