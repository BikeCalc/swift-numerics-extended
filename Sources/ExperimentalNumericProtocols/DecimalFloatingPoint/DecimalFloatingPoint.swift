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
public protocol DecimalFloatingPoint: Canonicalizable, FloatingPoint, Quantizable {
    /// The maximum number of decimal digits in the significand of a finite value.
    ///
    /// This count includes significant digits on both sides of the decimal point.
    static var significandDigitCount: Int { get }
}

extension DecimalFloatingPoint {
    /// The base used to represent decimal floating-point values.
    public static var radix: Int {
        return 10
    }
}

// MARK: - Canonicalizable

extension DecimalFloatingPoint {
    /// A Boolean value indicating whether this value can be canonicalized, which is always true.
    public var isCanonicalizable: Bool {
        return self.isSimplifiable
    }

    /// A Boolean value indicating whether this value already has its simplest decimal representation.
    ///
    /// This checks the decimal scale. Swift's `isCanonical` checks the floating-point encoding.
    public var isCanonicalized: Bool {
        return self.isSimplified
    }

    /// Returns this value with all removable trailing zeros discarded from the significand.
    ///
    /// For example, 1.2300 becomes 1.23 and 1200 becomes 12 × 10². Reduction stops at the largest
    /// supported quantum. Zero keeps its sign and takes a quantum of one. Nonfinite values are unchanged.
    ///
    /// - Returns: The simplified decimal representation of this value.
    public func canonicalized() -> Self {
        return self.simplified()
    }
}

// MARK: - Simplifiable

extension DecimalFloatingPoint {
    package var isSimplifiable: Bool {
        return true
    }

    package var isSimplified: Bool {
        return self.hasSameQuantum(as: self.simplified())
    }

    package func simplified() -> Self {
        guard self.isFinite == true else {
            return self
        }
        guard self.isZero == false else {
            return .init(signOf: self, magnitudeOf: .zero)
        }

        // A nonzero coefficient must retain at least one digit, and the quantum must fit in the format.
        let limit: Self.Exponent = Swift.min(self.exponent, Self.greatestFiniteMagnitude.quantum.exponent)
        var exponent: Self.Exponent = self.quantum.exponent
        var target: Self?

        while exponent < limit {
            exponent += 1
            let unit: Self = .init(sign: .plus, exponent: exponent, significand: 1)

            // Check divisibility before quantizing so removing a digit never signals inexact rounding.
            guard self.truncatingRemainder(dividingBy: unit).isZero == true else {
                break
            }

            target = unit
        }

        guard let target: Self else {
            return self
        }
        return self.quantized(
            by: target,
            rounding: .towardZero
        )
    }
}
