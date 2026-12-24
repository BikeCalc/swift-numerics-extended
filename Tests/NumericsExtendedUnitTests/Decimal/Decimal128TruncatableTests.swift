// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 Truncatable Tests")
internal struct Decimal128TruncatableTests {
    internal init() {}

    @available(anyAppleOS 26.0, *)
    private static let truncationArguments: Array<(String, Decimal128.DecimalPlace, String)> = [
        ("1.2345", 0, "1"),
        ("-1.2345", 0, "-1"),
        ("1.2345", 1, "1.2"),
        ("-1.2345", 1, "-1.2"),
        ("1.2345", 2, "1.23"),
        ("-1.2345", 2, "-1.23"),
        ("1.2399", 2, "1.23"),
        ("-1.2399", 2, "-1.23"),
        ("0.555", 2, "0.55"),
        ("-0.555", 2, "-0.55"),
        ("12.999", 2, "12.99"),
        ("-12.999", 2, "-12.99")
    ]

    @Test(
        "Truncated to succeeds",
        arguments: Self.truncationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatedToSucceeds(
        value: String,
        decimalPlace: Decimal128.DecimalPlace,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let expected: Decimal128 = try #require(Decimal128(expected))
        let result: Decimal128 = value.truncated(to: decimalPlace)
        #expect(result == expected)
    }

    @Test(
        "Truncate to succeeds",
        arguments: Self.truncationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func truncateToSucceeds(
        value: String,
        decimalPlace: Decimal128.DecimalPlace,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let expected: Decimal128 = try #require(Decimal128(expected))
        var result: Decimal128 = value
        result.truncate(to: decimalPlace)
        #expect(result == expected)
    }
}

extension Decimal128TruncatableTests {
    @Test(
        "Truncating follows toward-zero rule",
        arguments: [
            ("1.9", 0, "1"),
            ("-1.9", 0, "-1"),
            ("1.29", 1, "1.2"),
            ("-1.29", 1, "-1.2")
        ] as Array<(String, Decimal128.DecimalPlace, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatingFollowsTowardZeroRule(
        value: String,
        decimalPlace: Decimal128.DecimalPlace,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let expected: Decimal128 = try #require(Decimal128(expected))
        let result: Decimal128 = value.truncated(to: decimalPlace)
        #expect(result == expected)
    }

    @Test(
        "Truncating whole value preserves value",
        arguments: [
            ("1", 0),
            ("-1", 0),
            ("1", 2),
            ("-1", 2)
        ] as Array<(String, Decimal128.DecimalPlace)>
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatingWholeValuePreservesValue(
        value: String,
        decimalPlace: Decimal128.DecimalPlace
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.truncated(to: decimalPlace)
        #expect(result == value)
    }
}

// MARK: - NaN

extension Decimal128TruncatableTests {
    @Test(
        "Truncating NaN returns NaN",
        arguments: [
            ("nan", 0),
            ("nan", 2)
        ] as Array<(String, Decimal128.DecimalPlace)>
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatingNaNReturnsNaN(
        value: String,
        decimalPlace: Decimal128.DecimalPlace
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.truncated(to: decimalPlace)
        #expect(result.isNaN == true)
    }
}

// MARK: - Negative Infinity

extension Decimal128TruncatableTests {
    @Test(
        "Truncating negative infinity follows floating-point rules",
        arguments: [
            0,
            2
        ] as Array<Decimal128.DecimalPlace>
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatingNegativeInfinityFollowsFloatingPointRules(decimalPlace: Decimal128.DecimalPlace) {
        let result: Decimal128 = Decimal128.negativeInfinity.truncated(to: decimalPlace)
        #expect(result == .negativeInfinity)
    }
}

// MARK: - Negative Zero

extension Decimal128TruncatableTests {
    @Test(
        "Truncating negative zero preserves its sign",
        arguments: [
            ("-0", 0),
            ("-0", 2)
        ] as Array<(String, Decimal128.DecimalPlace)>
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatingNegativeZeroPreservesItsSign(
        value: String,
        decimalPlace: Decimal128.DecimalPlace
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.truncated(to: decimalPlace)
        #expect(result == Decimal128.zero)
        #expect(result.sign == .minus)
    }
}

// MARK: - Positive Infinity

extension Decimal128TruncatableTests {
    @Test(
        "Truncating positive infinity follows floating-point rules",
        arguments: [
            0,
            2
        ] as Array<Decimal128.DecimalPlace>
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatingPositiveInfinityFollowsFloatingPointRules(decimalPlace: Decimal128.DecimalPlace) {
        let result: Decimal128 = Decimal128.infinity.truncated(to: decimalPlace)
        #expect(result == .infinity)
    }
}

// MARK: - Positive Zero

extension Decimal128TruncatableTests {
    @Test(
        "Truncating positive zero preserves its sign",
        arguments: [
            ("0", 0),
            ("0", 2)
        ] as Array<(String, Decimal128.DecimalPlace)>
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatingPositiveZeroPreservesItsSign(
        value: String,
        decimalPlace: Decimal128.DecimalPlace
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.truncated(to: decimalPlace)
        #expect(result == Decimal128.zero)
        #expect(result.sign == .plus)
    }
}

// MARK: - Signaling NaN

extension Decimal128TruncatableTests {
    @Test(
        "Truncating preserves signaling NaN",
        arguments: [
            ("snan", 0),
            ("snan", 2)
        ] as Array<(String, Decimal128.DecimalPlace)>
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatingPreservesSignalingNaN(
        value: String,
        decimalPlace: Decimal128.DecimalPlace
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.truncated(to: decimalPlace)
        #expect(result.isSignalingNaN == true)
    }
}
