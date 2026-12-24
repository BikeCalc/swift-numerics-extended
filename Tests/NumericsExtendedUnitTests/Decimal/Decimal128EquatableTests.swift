// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 Equatable Tests")
internal struct Decimal128EquatableTests {
    internal init() {}

    private static let equalityArguments: Array<(String, String)> = [
        ("1", "1"),
        ("1", "2"),
        ("-1", "-1"),
        ("-1", "1"),
        ("0.5", "0.5"),
        ("0.5", "1.5"),
        ("-0.5", "-0.5"),
        ("-0.5", "0.5")
    ]

    @Test(
        "Equality predicates",
        arguments: Self.equalityArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func equalityPredicates(
        lhs: String,
        rhs: String
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let isEqualResult: Bool = Self.genericIsEqual(lhs, rhs)
        #expect(isEqualResult == (lhs == rhs))
        let isUnequalResult: Bool = lhs.isUnequal(to: rhs)
        #expect(isUnequalResult == (lhs != rhs))
    }
}

// MARK: - NaN

extension Decimal128EquatableTests {
    @Test(
        "NaN equality follows floating-point rules",
        arguments: [
            ("nan", "nan"),
            ("nan", "1"),
            ("1", "nan")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func nanEqualityFollowsFloatingPointRules(
        lhs: String,
        rhs: String
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let equalityResult: Bool = lhs == rhs
        #expect(equalityResult == false)
        let inequalityResult: Bool = lhs != rhs
        #expect(inequalityResult == true)
        let isEqualResult: Bool = Self.genericIsEqual(lhs, rhs)
        #expect(isEqualResult == false)
        let isUnequalResult: Bool = lhs.isUnequal(to: rhs)
        #expect(isUnequalResult == true)
    }
}

// MARK: - Negative Infinity

extension Decimal128EquatableTests {
    @Test(
        "Negative infinity equality follows floating-point rules",
        arguments: [
            ("-infinity", "-infinity", true),
            ("-infinity", "infinity", false)
        ] as Array<(String, String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityEqualityFollowsFloatingPointRules(
        lhs: String,
        rhs: String,
        expected: Bool
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let equalityResult: Bool = lhs == rhs
        #expect(equalityResult == expected)
        let inequalityResult: Bool = lhs != rhs
        #expect(inequalityResult == !expected)
        let isEqualResult: Bool = Self.genericIsEqual(lhs, rhs)
        #expect(isEqualResult == expected)
        let isUnequalResult: Bool = lhs.isUnequal(to: rhs)
        #expect(isUnequalResult == !expected)
    }
}

// MARK: - Negative Zero

extension Decimal128EquatableTests {
    @Test(
        "Negative zero equality follows floating-point rules",
        arguments: [
            ("-0", "-0", true),
            ("-0", "0", true),
            ("-0", "-1", false)
        ] as Array<(String, String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroEqualityFollowsFloatingPointRules(
        lhs: String,
        rhs: String,
        expected: Bool
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let equalityResult: Bool = lhs == rhs
        #expect(equalityResult == expected)
        let inequalityResult: Bool = lhs != rhs
        #expect(inequalityResult == !expected)
        let isEqualResult: Bool = Self.genericIsEqual(lhs, rhs)
        #expect(isEqualResult == expected)
        let isUnequalResult: Bool = lhs.isUnequal(to: rhs)
        #expect(isUnequalResult == !expected)
    }
}

// MARK: - Positive Infinity

extension Decimal128EquatableTests {
    @Test(
        "Positive infinity equality follows floating-point rules",
        arguments: [
            ("infinity", "infinity", true),
            ("infinity", "-infinity", false)
        ] as Array<(String, String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinityEqualityFollowsFloatingPointRules(
        lhs: String,
        rhs: String,
        expected: Bool
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let equalityResult: Bool = lhs == rhs
        #expect(equalityResult == expected)
        let inequalityResult: Bool = lhs != rhs
        #expect(inequalityResult == !expected)
        let isEqualResult: Bool = Self.genericIsEqual(lhs, rhs)
        #expect(isEqualResult == expected)
        let isUnequalResult: Bool = lhs.isUnequal(to: rhs)
        #expect(isUnequalResult == !expected)
    }
}

// MARK: - Positive Zero

extension Decimal128EquatableTests {
    @Test(
        "Positive zero equality follows floating-point rules",
        arguments: [
            ("0", "0", true),
            ("0", "-0", true),
            ("0", "1", false)
        ] as Array<(String, String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroEqualityFollowsFloatingPointRules(
        lhs: String,
        rhs: String,
        expected: Bool
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let equalityResult: Bool = lhs == rhs
        #expect(equalityResult == expected)
        let inequalityResult: Bool = lhs != rhs
        #expect(inequalityResult == !expected)
        let isEqualResult: Bool = Self.genericIsEqual(lhs, rhs)
        #expect(isEqualResult == expected)
        let isUnequalResult: Bool = lhs.isUnequal(to: rhs)
        #expect(isUnequalResult == !expected)
    }
}

// MARK: - Signaling NaN

extension Decimal128EquatableTests {
    @Test(
        "Signaling NaN equality follows floating-point rules",
        arguments: [
            ("snan", "snan"),
            ("snan", "1"),
            ("1", "snan")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNEqualityFollowsFloatingPointRules(
        lhs: String,
        rhs: String
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let equalityResult: Bool = lhs == rhs
        #expect(equalityResult == false)
        let inequalityResult: Bool = lhs != rhs
        #expect(inequalityResult == true)
        let isEqualResult: Bool = Self.genericIsEqual(lhs, rhs)
        #expect(isEqualResult == false)
        let isUnequalResult: Bool = lhs.isUnequal(to: rhs)
        #expect(isUnequalResult == true)
    }
}

extension Decimal128EquatableTests {
    private static func genericIsEqual<Value>(
        _ lhs: Value,
        _ rhs: Value
    ) -> Bool
    where Value: Equatable {
        return lhs.isEqual(to: rhs)
    }
}
