// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 Negateable Tests")
internal struct Decimal128NegateableTests {
    internal init() {}

    private static let negationArguments: Array<(String, String)> = [
        ("1", "-1"),
        ("-1", "1"),
        ("5", "-5"),
        ("-5", "5"),
        ("0.5", "-0.5"),
        ("-0.5", "0.5"),
        ("1.5", "-1.5"),
        ("-1.5", "1.5")
    ]

    private static let additiveInverseArguments: Array<String> = [
        "0",
        "-0",
        "1",
        "-1",
        "5",
        "-5",
        "0.5",
        "-0.5",
        "1.5",
        "-1.5"
    ]

    @Test(
        "Negation succeeds",
        arguments: Self.negationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func negationSucceeds(
        value: String,
        negation: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let negation: Decimal128 = try #require(Decimal128(negation))
        let result: Decimal128 = -value
        #expect(result == negation)
    }

    @Test(
        "Negating succeeds",
        arguments: Self.negationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func negatingSucceeds(
        value: String,
        negation: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let negation: Decimal128 = try #require(Decimal128(negation))
        let result: Decimal128 = value.negating()
        #expect(result == negation)
    }

    @Test(
        "Negate succeeds",
        arguments: Self.negationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func negateSucceeds(
        value: String,
        negation: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let negation: Decimal128 = try #require(Decimal128(negation))
        var result: Decimal128 = value
        result.negate()
        #expect(result == negation)
    }

    @Test(
        "Is negative",
        arguments: [
            ("1", false),
            ("-1", true),
            ("5", false),
            ("-5", true),
            ("0.5", false),
            ("-0.5", true),
            ("1.5", false),
            ("-1.5", true)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func isNegative(
        value: String,
        expected: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        #expect(value.isNegative == expected)
    }

    @Test(
        "Is positive",
        arguments: [
            ("1", true),
            ("-1", false),
            ("5", true),
            ("-5", false),
            ("0.5", true),
            ("-0.5", false),
            ("1.5", true),
            ("-1.5", false)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func isPositive(
        value: String,
        expected: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        #expect(value.isPositive == expected)
    }

    @Test(
        "Is signed",
        arguments: [
            ("1", true),
            ("-1", true),
            ("5", true),
            ("-5", true),
            ("0.5", true),
            ("-0.5", true),
            ("1.5", true),
            ("-1.5", true)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func isSigned(
        value: String,
        expected: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        #expect(value.isSigned == expected)
    }

    @Test(
        "Is opposite",
        arguments: [
            ("1", "1", false),
            ("-1", "-1", false),
            ("-1", "1", true),
            ("1", "-1", true),
            ("0.5", "0.5", false),
            ("-0.5", "-0.5", false),
            ("-0.5", "0.5", true),
            ("0.5", "-0.5", true)
        ] as Array<(String, String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func isOpposite(
        value: String,
        other: String,
        expected: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let other: Decimal128 = try #require(Decimal128(other))
        let result: Bool = value.isOpposite(of: other)
        #expect(result == expected)
    }
}

extension Decimal128NegateableTests {
    @Test(
        "Negating twice returns original value",
        arguments: Self.additiveInverseArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func negatingTwiceReturnsOriginalValue(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.negating().negating()
        #expect(result == value)
    }
}

// MARK: - NaN

extension Decimal128NegateableTests {
    @Test("NaN sign predicates follow floating-point rules")
    @available(anyAppleOS 26.0, *)
    internal func nanSignPredicatesFollowFloatingPointRules() {
        #expect(Decimal128.nan.isNegative == false)
        #expect(Decimal128.nan.isPositive == false)
        #expect(Decimal128.nan.isSigned == true)
    }

    @Test(
        "NaN opposite follows floating-point rules",
        arguments: [
            "0",
            "-0",
            "1",
            "-1",
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func nanOppositeFollowsFloatingPointRules(other: String) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let firstResult: Bool = Decimal128.nan.isOpposite(of: other)
        #expect(firstResult == false)
        let secondResult: Bool = other.isOpposite(of: .nan)
        #expect(secondResult == false)
    }

    @Test("Negating NaN returns NaN")
    @available(anyAppleOS 26.0, *)
    internal func negatingNaNReturnsNaN() {
        let operatorResult: Decimal128 = -Decimal128.nan
        let methodResult: Decimal128 = Decimal128.nan.negating()
        var mutatingResult: Decimal128 = Decimal128.nan
        mutatingResult.negate()
        #expect(operatorResult.isNaN == true)
        #expect(methodResult.isNaN == true)
        #expect(mutatingResult.isNaN == true)
    }
}

// MARK: - Negative Infinity

extension Decimal128NegateableTests {
    @Test("Negative infinity sign predicates follow floating-point rules")
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinitySignPredicatesFollowFloatingPointRules() {
        #expect(Decimal128.negativeInfinity.isNegative == true)
        #expect(Decimal128.negativeInfinity.isPositive == false)
        #expect(Decimal128.negativeInfinity.isSigned == true)
    }

    @Test(
        "Negative infinity opposite follows floating-point rules",
        arguments: [
            ("-infinity", false),
            ("infinity", true)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityOppositeFollowsFloatingPointRules(
        other: String,
        expected: Bool
    ) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let result: Bool = Decimal128.negativeInfinity.isOpposite(of: other)
        #expect(result == expected)
    }

    @Test("Negating negative infinity follows floating-point rules")
    @available(anyAppleOS 26.0, *)
    internal func negatingNegativeInfinityFollowsFloatingPointRules() {
        let operatorResult: Decimal128 = -Decimal128.negativeInfinity
        let methodResult: Decimal128 = Decimal128.negativeInfinity.negating()
        var mutatingResult: Decimal128 = Decimal128.negativeInfinity
        mutatingResult.negate()
        #expect(operatorResult == .infinity)
        #expect(methodResult == .infinity)
        #expect(mutatingResult == .infinity)
    }
}

// MARK: - Negative Zero

extension Decimal128NegateableTests {
    @Test("Negative zero sign predicates follow floating-point rules")
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroSignPredicatesFollowFloatingPointRules() {
        #expect(Decimal128.negativeZero.isNegative == false)
        #expect(Decimal128.negativeZero.isPositive == false)
        #expect(Decimal128.negativeZero.isSigned == true)
    }

    @Test(
        "Negative zero opposite follows floating-point rules",
        arguments: [
            ("0", true),
            ("-0", true)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroOppositeFollowsFloatingPointRules(
        other: String,
        expected: Bool
    ) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let result: Bool = Decimal128.negativeZero.isOpposite(of: other)
        #expect(result == expected)
    }

    @Test("Negating negative zero follows floating-point rules")
    @available(anyAppleOS 26.0, *)
    internal func negatingNegativeZeroFollowsFloatingPointRules() {
        let operatorResult: Decimal128 = -Decimal128.negativeZero
        let methodResult: Decimal128 = Decimal128.negativeZero.negating()
        var mutatingResult: Decimal128 = Decimal128.negativeZero
        mutatingResult.negate()
        #expect(operatorResult == .zero)
        #expect(operatorResult.sign == .plus)
        #expect(methodResult == .zero)
        #expect(methodResult.sign == .plus)
        #expect(mutatingResult == .zero)
        #expect(mutatingResult.sign == .plus)
    }
}

// MARK: - Positive Infinity

extension Decimal128NegateableTests {
    @Test("Positive infinity sign predicates follow floating-point rules")
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinitySignPredicatesFollowFloatingPointRules() {
        #expect(Decimal128.infinity.isNegative == false)
        #expect(Decimal128.infinity.isPositive == true)
        #expect(Decimal128.infinity.isSigned == true)
    }

    @Test(
        "Positive infinity opposite follows floating-point rules",
        arguments: [
            ("infinity", false),
            ("-infinity", true)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinityOppositeFollowsFloatingPointRules(
        other: String,
        expected: Bool
    ) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let result: Bool = Decimal128.infinity.isOpposite(of: other)
        #expect(result == expected)
    }

    @Test("Negating positive infinity follows floating-point rules")
    @available(anyAppleOS 26.0, *)
    internal func negatingPositiveInfinityFollowsFloatingPointRules() {
        let operatorResult: Decimal128 = -Decimal128.infinity
        let methodResult: Decimal128 = Decimal128.infinity.negating()
        var mutatingResult: Decimal128 = Decimal128.infinity
        mutatingResult.negate()
        #expect(operatorResult == .negativeInfinity)
        #expect(methodResult == .negativeInfinity)
        #expect(mutatingResult == .negativeInfinity)
    }
}

// MARK: - Positive Zero

extension Decimal128NegateableTests {
    @Test(
        "Adding value and its negation returns positive zero",
        arguments: Self.additiveInverseArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func addingValueAndItsNegationReturnsPositiveZero(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value + value.negating()
        #expect(result == Decimal128.zero)
        #expect(result.sign == .plus)
    }

    @Test("Positive zero sign predicates follow floating-point rules")
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroSignPredicatesFollowFloatingPointRules() {
        #expect(Decimal128.zero.isNegative == false)
        #expect(Decimal128.zero.isPositive == false)
        #expect(Decimal128.zero.isSigned == true)
    }

    @Test(
        "Positive zero opposite follows floating-point rules",
        arguments: [
            ("0", true),
            ("-0", true)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroOppositeFollowsFloatingPointRules(
        other: String,
        expected: Bool
    ) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let result: Bool = Decimal128.zero.isOpposite(of: other)
        #expect(result == expected)
    }

    @Test("Negating positive zero follows floating-point rules")
    @available(anyAppleOS 26.0, *)
    internal func negatingPositiveZeroFollowsFloatingPointRules() {
        let operatorResult: Decimal128 = -Decimal128.zero
        let methodResult: Decimal128 = Decimal128.zero.negating()
        var mutatingResult: Decimal128 = Decimal128.zero
        mutatingResult.negate()
        #expect(operatorResult == .zero)
        #expect(operatorResult.sign == .minus)
        #expect(methodResult == .zero)
        #expect(methodResult.sign == .minus)
        #expect(mutatingResult == .zero)
        #expect(mutatingResult.sign == .minus)
    }
}

// MARK: - Signaling NaN

extension Decimal128NegateableTests {
    @Test("Signaling NaN sign predicates follow floating-point rules")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNSignPredicatesFollowFloatingPointRules() {
        #expect(Decimal128.signalingNaN.isNegative == false)
        #expect(Decimal128.signalingNaN.isPositive == false)
        #expect(Decimal128.signalingNaN.isSigned == true)
    }

    @Test(
        "Signaling NaN opposite follows floating-point rules",
        arguments: [
            "0",
            "-0",
            "1",
            "-1",
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNOppositeFollowsFloatingPointRules(other: String) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let firstResult: Bool = Decimal128.signalingNaN.isOpposite(of: other)
        #expect(firstResult == false)
        let secondResult: Bool = other.isOpposite(of: .signalingNaN)
        #expect(secondResult == false)
    }

    @Test("Negating signaling NaN returns signaling NaN")
    @available(anyAppleOS 26.0, *)
    internal func negatingSignalingNaNReturnsSignalingNaN() {
        let operatorResult: Decimal128 = -Decimal128.signalingNaN
        let methodResult: Decimal128 = Decimal128.signalingNaN.negating()
        var mutatingResult: Decimal128 = Decimal128.signalingNaN
        mutatingResult.negate()
        #expect(operatorResult.isSignalingNaN == true)
        #expect(methodResult.isSignalingNaN == true)
        #expect(mutatingResult.isSignalingNaN == true)
    }
}
