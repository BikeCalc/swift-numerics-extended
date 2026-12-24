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

    private static let truncationArguments: Array<(String, UInt, String)> = [
        ("1.2345", .init(0), "1"),
        ("-1.2345", .init(0), "-1"),
        ("1.2345", .init(1), "1.2"),
        ("-1.2345", .init(1), "-1.2"),
        ("1.2345", .init(2), "1.23"),
        ("-1.2345", .init(2), "-1.23"),
        ("1.2399", .init(2), "1.23"),
        ("-1.2399", .init(2), "-1.23"),
        ("0.555", .init(2), "0.55"),
        ("-0.555", .init(2), "-0.55"),
        ("12.999", .init(2), "12.99"),
        ("-12.999", .init(2), "-12.99")
    ]

    @Test(
        "Truncated to succeeds",
        arguments: Self.truncationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatedToSucceeds(
        value: String,
        decimalPlace: UInt,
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
        decimalPlace: UInt,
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
            ("1.9", .init(0), "1"),
            ("-1.9", .init(0), "-1"),
            ("1.29", .init(1), "1.2"),
            ("-1.29", .init(1), "-1.2")
        ] as Array<(String, UInt, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatingFollowsTowardZeroRule(
        value: String,
        decimalPlace: UInt,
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
            ("1", .init(0)),
            ("-1", .init(0)),
            ("1", .init(2)),
            ("-1", .init(2))
        ] as Array<(String, UInt)>
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatingWholeValuePreservesValue(
        value: String,
        decimalPlace: UInt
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
            ("nan", .init(0)),
            ("nan", .init(2))
        ] as Array<(String, UInt)>
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatingNaNReturnsNaN(
        value: String,
        decimalPlace: UInt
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
            .init(0),
            .init(2)
        ] as Array<UInt>
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatingNegativeInfinityFollowsFloatingPointRules(decimalPlace: UInt) {
        let result: Decimal128 = Decimal128.negativeInfinity.truncated(to: decimalPlace)
        #expect(result == .negativeInfinity)
    }
}

// MARK: - Negative Zero

extension Decimal128TruncatableTests {
    @Test(
        "Truncating negative zero preserves its sign",
        arguments: [
            ("-0", .init(0)),
            ("-0", .init(2))
        ] as Array<(String, UInt)>
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatingNegativeZeroPreservesItsSign(
        value: String,
        decimalPlace: UInt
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
            .init(0),
            .init(2)
        ] as Array<UInt>
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatingPositiveInfinityFollowsFloatingPointRules(decimalPlace: UInt) {
        let result: Decimal128 = Decimal128.infinity.truncated(to: decimalPlace)
        #expect(result == .infinity)
    }
}

// MARK: - Positive Zero

extension Decimal128TruncatableTests {
    @Test(
        "Truncating positive zero preserves its sign",
        arguments: [
            ("0", .init(0)),
            ("0", .init(2))
        ] as Array<(String, UInt)>
    )
    @available(anyAppleOS 26.0, *)
    internal func truncatingPositiveZeroPreservesItsSign(
        value: String,
        decimalPlace: UInt
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.truncated(to: decimalPlace)
        #expect(result == Decimal128.zero)
        #expect(result.sign == .plus)
    }
}
