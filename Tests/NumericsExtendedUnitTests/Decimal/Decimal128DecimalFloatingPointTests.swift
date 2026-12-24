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

@Suite("Decimal128 DecimalFloatingPoint Tests")
internal struct Decimal128DecimalFloatingPointTests {
    internal init() {}

    @Test("Radix")
    @available(anyAppleOS 26.0, *)
    internal func radix() {
        let result: Int = genericRadix(Decimal128.self)
        #expect(result == 10)
    }

    @Test("Significand digit count")
    @available(anyAppleOS 26.0, *)
    internal func significandDigitCount() {
        let result: Int = genericSignificandDigitCount(Decimal128.self)
        #expect(result == 34)
    }

    @Test(
        "Significand width",
        arguments: [
            ("1", 0),
            ("1.25", 2),
            ("-1.2500", 2),
            ("125000", 2),
            ("0.0125", 2),
            ("1.0001e6144", 4),
            ("1e-6176", 0),
            ("1.25e-6174", 2)
        ] as Array<(String, Int)>
    )
    @available(anyAppleOS 26.0, *)
    internal func significandWidth(
        value: String,
        expected: Int
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Int = genericSignificandWidth(value)
        #expect(result == expected)
    }
}

// MARK: - Greatest Finite Magnitude

extension Decimal128DecimalFloatingPointTests {
    @Test("Greatest finite magnitude has a significand width of 33")
    @available(anyAppleOS 26.0, *)
    internal func greatestFiniteMagnitudeSignificandWidth() {
        let result: Int = genericSignificandWidth(Decimal128.greatestFiniteMagnitude)
        #expect(result == 33)
    }
}

// MARK: - NaN

extension Decimal128DecimalFloatingPointTests {
    @Test("NaN has a significand width of -1")
    @available(anyAppleOS 26.0, *)
    internal func nanSignificandWidth() {
        let result: Int = genericSignificandWidth(Decimal128.nan)
        #expect(result == -1)
    }
}

// MARK: - Negative Infinity

extension Decimal128DecimalFloatingPointTests {
    @Test("Negative infinity has a significand width of -1")
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinitySignificandWidth() {
        let result: Int = genericSignificandWidth(Decimal128.negativeInfinity)
        #expect(result == -1)
    }
}

// MARK: - Negative Zero

extension Decimal128DecimalFloatingPointTests {
    @Test("Negative zero has a significand width of -1")
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroSignificandWidth() {
        let result: Int = genericSignificandWidth(Decimal128.negativeZero)
        #expect(result == -1)
    }
}

// MARK: - Positive Infinity

extension Decimal128DecimalFloatingPointTests {
    @Test("Positive infinity has a significand width of -1")
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinitySignificandWidth() {
        let result: Int = genericSignificandWidth(Decimal128.infinity)
        #expect(result == -1)
    }
}

// MARK: - Positive Zero

extension Decimal128DecimalFloatingPointTests {
    @Test("Positive zero has a significand width of -1")
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroSignificandWidth() {
        let result: Int = genericSignificandWidth(Decimal128.zero)
        #expect(result == -1)
    }
}

// MARK: - Signaling NaN

extension Decimal128DecimalFloatingPointTests {
    @Test("Signaling NaN has a significand width of -1")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNSignificandWidth() {
        let result: Int = genericSignificandWidth(Decimal128.signalingNaN)
        #expect(result == -1)
    }
}
