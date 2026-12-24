// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import NumericsExtendedTestSupport
import Testing

@testable import NumericsExtended

@Suite("Decimal128 Invertible Tests")
internal struct Decimal128InvertibleTests {
    internal init() {}

    @Test(
        "Reciprocal",
        arguments: [
            ("2", "0.5"),
            ("4", "0.25"),
            ("-2", "-0.5"),
            ("-4", "-0.25"),
            ("0.5", "2"),
            ("0.25", "4"),
            ("-0.5", "-2"),
            ("-0.25", "-4")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func reciprocal(
        dividend: String,
        expected: String
    ) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let expected: Decimal128.Reciprocal = try #require(Decimal128(expected))
        let result: Decimal128.Reciprocal? = genericReciprocal(dividend)
        #expect(result == expected)
    }

    @Test(
        "Is invertible",
        arguments: [
            "2",
            "3",
            "-2",
            "-3",
            "0.5",
            "1.5",
            "-0.5",
            "-1.5"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func isInvertible(dividend: String) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        #expect(dividend.isInvertible == true)
    }
}

// MARK: - Greatest Finite Magnitude

extension Decimal128InvertibleTests {
    @Test(
        "Reciprocal of greatest finite magnitude returns nil",
        arguments: [
            .plus,
            .minus
        ] as Array<FloatingPointSign>
    )
    @available(anyAppleOS 26.0, *)
    internal func reciprocalOfGreatestFiniteMagnitudeReturnsNil(sign: FloatingPointSign) {
        let dividend: Decimal128 = sign == .plus ? .greatestFiniteMagnitude : -.greatestFiniteMagnitude
        let result: Decimal128.Reciprocal? = genericReciprocal(dividend)
        #expect(result == nil)
    }

    @Test(
        "Greatest Finite Magnitude is not invertible",
        arguments: [
            .plus,
            .minus
        ] as Array<FloatingPointSign>
    )
    @available(anyAppleOS 26.0, *)
    internal func greatestFiniteMagnitudeIsNotInvertible(sign: FloatingPointSign) {
        let dividend: Decimal128 = sign == .plus ? .greatestFiniteMagnitude : -.greatestFiniteMagnitude
        #expect(dividend.isInvertible == false)
    }
}

// MARK: - Least Nonzero Magnitude

extension Decimal128InvertibleTests {
    @Test(
        "Reciprocal of least nonzero magnitude returns nil",
        arguments: [
            .plus,
            .minus
        ] as Array<FloatingPointSign>
    )
    @available(anyAppleOS 26.0, *)
    internal func reciprocalOfLeastNonzeroMagnitudeReturnsNil(sign: FloatingPointSign) {
        let dividend: Decimal128 = sign == .plus ? .leastNonzeroMagnitude : -.leastNonzeroMagnitude
        let result: Decimal128.Reciprocal? = genericReciprocal(dividend)
        #expect(result == nil)
    }

    @Test(
        "Least Nonzero Magnitude is not invertible",
        arguments: [
            .plus,
            .minus
        ] as Array<FloatingPointSign>
    )
    @available(anyAppleOS 26.0, *)
    internal func leastNonzeroMagnitudeIsNotInvertible(sign: FloatingPointSign) {
        let dividend: Decimal128 = sign == .plus ? .leastNonzeroMagnitude : -.leastNonzeroMagnitude
        #expect(dividend.isInvertible == false)
    }
}

// MARK: - NaN

extension Decimal128InvertibleTests {
    @Test("Reciprocal of NaN returns NaN")
    @available(anyAppleOS 26.0, *)
    internal func reciprocalOfNaNReturnsNaN() {
        let result: Decimal128.Reciprocal? = genericReciprocal(Decimal128.nan)
        #expect(result?.isNaN == true)
    }

    @Test("NaN is invertible")
    @available(anyAppleOS 26.0, *)
    internal func nanIsInvertible() {
        #expect(Decimal128.nan.isInvertible == true)
    }
}

// MARK: - Negative Infinity

extension Decimal128InvertibleTests {
    @Test("Reciprocal of negative infinity returns negative zero")
    @available(anyAppleOS 26.0, *)
    internal func reciprocalOfNegativeInfinityReturnsNegativeZero() {
        let result: Decimal128.Reciprocal? = genericReciprocal(Decimal128.negativeInfinity)
        #expect(result == Decimal128.zero)
        #expect(result?.sign == .minus)
    }

    @Test("Negative infinity is invertible")
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityIsInvertible() {
        #expect(Decimal128.negativeInfinity.isInvertible == true)
    }
}

// MARK: - Negative Zero

extension Decimal128InvertibleTests {
    @Test("Reciprocal of negative zero returns negative infinity")
    @available(anyAppleOS 26.0, *)
    internal func reciprocalOfNegativeZeroReturnsNegativeInfinity() {
        let result: Decimal128.Reciprocal? = genericReciprocal(Decimal128.negativeZero)
        #expect(result == Decimal128.negativeInfinity)
    }

    @Test("Negative zero is invertible")
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroIsInvertible() {
        #expect(Decimal128.negativeZero.isInvertible == true)
    }
}

// MARK: - Positive Infinity

extension Decimal128InvertibleTests {
    @Test("Reciprocal of positive infinity returns positive zero")
    @available(anyAppleOS 26.0, *)
    internal func reciprocalOfPositiveInfinityReturnsPositiveZero() {
        let result: Decimal128.Reciprocal? = genericReciprocal(Decimal128.infinity)
        #expect(result == Decimal128.zero)
        #expect(result?.sign == .plus)
    }

    @Test("Positive infinity is invertible")
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinityIsInvertible() {
        #expect(Decimal128.infinity.isInvertible == true)
    }
}

// MARK: - Positive Zero

extension Decimal128InvertibleTests {
    @Test("Reciprocal of positive zero returns positive infinity")
    @available(anyAppleOS 26.0, *)
    internal func reciprocalOfPositiveZeroReturnsPositiveInfinity() {
        let result: Decimal128.Reciprocal? = genericReciprocal(Decimal128.zero)
        #expect(result == Decimal128.infinity)
    }

    @Test("Positive zero is invertible")
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroIsInvertible() {
        #expect(Decimal128.zero.isInvertible == true)
    }
}

// MARK: - Signaling NaN

extension Decimal128InvertibleTests {
    @Test("Reciprocal of signaling NaN returns NaN")
    @available(anyAppleOS 26.0, *)
    internal func reciprocalOfSignalingNaNReturnsNaN() {
        let result: Decimal128.Reciprocal? = genericReciprocal(Decimal128.signalingNaN)
        #expect(result?.isNaN == true)
        #expect(result?.isSignalingNaN == false)
    }

    @Test("Signaling NaN is invertible")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNIsInvertible() {
        #expect(Decimal128.signalingNaN.isInvertible == true)
    }
}
