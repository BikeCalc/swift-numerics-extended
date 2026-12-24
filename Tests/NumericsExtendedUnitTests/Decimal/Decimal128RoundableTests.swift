// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 Roundable Tests")
internal struct Decimal128RoundableTests {
    internal init() {}

    @available(anyAppleOS 26.0, *)
    private static let roundingArguments: Array<(String, Decimal128.DecimalPlace, String)> = [
        ("1.2345", 0, "1"),
        ("-1.2345", 0, "-1"),
        ("1.2345", 1, "1.2"),
        ("-1.2345", 1, "-1.2"),
        ("1.2345", 2, "1.23"),
        ("-1.2345", 2, "-1.23"),
        ("1.2355", 2, "1.24"),
        ("-1.2355", 2, "-1.24"),
        ("0.555", 2, "0.56"),
        ("-0.555", 2, "-0.56"),
        ("12.999", 2, "13"),
        ("-12.999", 2, "-13")
    ]

    @Test(
        "Rounded to succeeds",
        arguments: Self.roundingArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func roundedToSucceeds(
        value: String,
        decimalPlace: Decimal128.DecimalPlace,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let expected: Decimal128 = try #require(Decimal128(expected))
        let result: Decimal128 = value.rounded(to: decimalPlace)
        #expect(result == expected)
    }

    @Test(
        "Round to succeeds",
        arguments: Self.roundingArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func roundToSucceeds(
        value: String,
        decimalPlace: Decimal128.DecimalPlace,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let expected: Decimal128 = try #require(Decimal128(expected))
        var result: Decimal128 = value
        result.round(to: decimalPlace)
        #expect(result == expected)
    }
}

extension Decimal128RoundableTests {
    @Test(
        "Rounding midpoint follows away-from-zero rule",
        arguments: [
            ("1.5", 0, "2"),
            ("-1.5", 0, "-2"),
            ("1.25", 1, "1.3"),
            ("-1.25", 1, "-1.3")
        ] as Array<(String, Decimal128.DecimalPlace, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func roundingMidpointFollowsAwayFromZeroRule(
        value: String,
        decimalPlace: Decimal128.DecimalPlace,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let expected: Decimal128 = try #require(Decimal128(expected))
        let result: Decimal128 = value.rounded(to: decimalPlace)
        #expect(result == expected)
    }

    @Test(
        "Rounding whole value preserves value",
        arguments: [
            ("1", 0),
            ("-1", 0),
            ("1", 2),
            ("-1", 2)
        ] as Array<(String, Decimal128.DecimalPlace)>
    )
    @available(anyAppleOS 26.0, *)
    internal func roundingWholeValuePreservesValue(
        value: String,
        decimalPlace: Decimal128.DecimalPlace
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.rounded(to: decimalPlace)
        #expect(result == value)
    }
}

// MARK: - NaN

extension Decimal128RoundableTests {
    @Test(
        "Rounding NaN returns NaN",
        arguments: [
            ("nan", 0),
            ("nan", 2)
        ] as Array<(String, Decimal128.DecimalPlace)>
    )
    @available(anyAppleOS 26.0, *)
    internal func roundingNaNReturnsNaN(
        value: String,
        decimalPlace: Decimal128.DecimalPlace
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.rounded(to: decimalPlace)
        #expect(result.isNaN == true)
    }
}

// MARK: - Negative Infinity

extension Decimal128RoundableTests {
    @Test(
        "Rounding negative infinity follows floating-point rules",
        arguments: [
            0,
            2
        ] as Array<Decimal128.DecimalPlace>
    )
    @available(anyAppleOS 26.0, *)
    internal func roundingNegativeInfinityFollowsFloatingPointRules(decimalPlace: Decimal128.DecimalPlace) {
        let result: Decimal128 = Decimal128.negativeInfinity.rounded(to: decimalPlace)
        #expect(result == .negativeInfinity)
    }
}

// MARK: - Negative Zero

extension Decimal128RoundableTests {
    @Test(
        "Rounding negative zero preserves its sign",
        arguments: [
            ("-0", 0),
            ("-0", 2)
        ] as Array<(String, Decimal128.DecimalPlace)>
    )
    @available(anyAppleOS 26.0, *)
    internal func roundingNegativeZeroPreservesItsSign(
        value: String,
        decimalPlace: Decimal128.DecimalPlace
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.rounded(to: decimalPlace)
        #expect(result == Decimal128.zero)
        #expect(result.sign == .minus)
    }
}

// MARK: - Positive Infinity

extension Decimal128RoundableTests {
    @Test(
        "Rounding positive infinity follows floating-point rules",
        arguments: [
            0,
            2
        ] as Array<Decimal128.DecimalPlace>
    )
    @available(anyAppleOS 26.0, *)
    internal func roundingPositiveInfinityFollowsFloatingPointRules(decimalPlace: Decimal128.DecimalPlace) {
        let result: Decimal128 = Decimal128.infinity.rounded(to: decimalPlace)
        #expect(result == .infinity)
    }
}

// MARK: - Positive Zero

extension Decimal128RoundableTests {
    @Test(
        "Rounding positive zero preserves its sign",
        arguments: [
            ("0", 0),
            ("0", 2)
        ] as Array<(String, Decimal128.DecimalPlace)>
    )
    @available(anyAppleOS 26.0, *)
    internal func roundingPositiveZeroPreservesItsSign(
        value: String,
        decimalPlace: Decimal128.DecimalPlace
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.rounded(to: decimalPlace)
        #expect(result == Decimal128.zero)
        #expect(result.sign == .plus)
    }
}

// MARK: - Signaling NaN

extension Decimal128RoundableTests {
    @Test(
        "Rounding preserves signaling NaN",
        arguments: [
            ("snan", 0),
            ("snan", 2)
        ] as Array<(String, Decimal128.DecimalPlace)>
    )
    @available(anyAppleOS 26.0, *)
    internal func roundingPreservesSignalingNaN(
        value: String,
        decimalPlace: Decimal128.DecimalPlace
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.rounded(to: decimalPlace)
        #expect(result.isSignalingNaN == true)
    }
}
