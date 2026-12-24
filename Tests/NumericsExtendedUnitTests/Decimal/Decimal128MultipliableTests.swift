// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 Multipliable Tests")
internal struct Decimal128MultipliableTests {
    internal init() {}

    private static let multiplicationArguments: Array<(String, String, String)> = [
        ("2", "3", "6"),
        ("3", "4", "12"),
        ("-2", "3", "-6"),
        ("-3", "-4", "12"),
        ("0.5", "1.5", "0.75"),
        ("1.5", "2.5", "3.75"),
        ("-0.5", "1.5", "-0.75"),
        ("-1.5", "-2.5", "3.75")
    ]

    private static let doublingArguments: Array<(String, String)> = [
        ("2", "4"),
        ("3", "6"),
        ("-2", "-4"),
        ("-3", "-6"),
        ("0.5", "1"),
        ("1.5", "3"),
        ("-0.5", "-1"),
        ("-1.5", "-3")
    ]

    @Test(
        "Is multiple of",
        arguments: [
            ("6", "3", true),
            ("7", "3", false),
            ("-6", "3", true),
            ("-7", "3", false),
            ("1.5", "0.5", true),
            ("1.5", "2.5", false),
            ("-1.5", "0.5", true),
            ("-1.5", "2.5", false)
        ] as Array<(String, String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func isMultipleOf(
        multiplicand: String,
        multiplier: String,
        expected: Bool
    ) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let multiplier: Decimal128 = try #require(Decimal128(multiplier))
        let result: Bool = multiplicand.isMultiple(of: multiplier)
        #expect(result == expected)
    }

    @Test(
        "Multiplication succeeds",
        arguments: Self.multiplicationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func multiplicationSucceeds(
        multiplicand: String,
        multiplier: String,
        product: String
    ) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let multiplier: Decimal128.Multiplier = try #require(Decimal128(multiplier))
        let product: Decimal128 = try #require(Decimal128(product))
        let result: Decimal128 = multiplicand * multiplier
        #expect(result == product)
    }

    @Test(
        "Multiplication equal succeeds",
        arguments: Self.multiplicationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func multiplicationEqualSucceeds(
        multiplicand: String,
        multiplier: String,
        product: String
    ) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let multiplier: Decimal128.Multiplier = try #require(Decimal128(multiplier))
        let product: Decimal128 = try #require(Decimal128(product))
        var result: Decimal128 = multiplicand
        result *= multiplier
        #expect(result == product)
    }

    @Test(
        "Multiplying by succeeds",
        arguments: Self.multiplicationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func multiplyingBySucceeds(
        multiplicand: String,
        multiplier: String,
        product: String
    ) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let multiplier: Decimal128.Multiplier = try #require(Decimal128(multiplier))
        let product: Decimal128 = try #require(Decimal128(product))
        let result: Decimal128 = try multiplicand.multiplying(by: multiplier)
        #expect(result == product)
    }

    @Test(
        "Multiply by succeeds",
        arguments: Self.multiplicationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func multiplyBySucceeds(
        multiplicand: String,
        multiplier: String,
        product: String
    ) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let multiplier: Decimal128.Multiplier = try #require(Decimal128(multiplier))
        let product: Decimal128 = try #require(Decimal128(product))
        var result: Decimal128 = multiplicand
        try result.multiply(by: multiplier)
        #expect(result == product)
    }

    @Test(
        "Doubled succeeds",
        arguments: Self.doublingArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func doubledSucceeds(
        multiplicand: String,
        product: String
    ) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let product: Decimal128 = try #require(Decimal128(product))
        let result: Decimal128 = multiplicand.doubled()
        #expect(result == product)
    }

    @Test(
        "Double succeeds",
        arguments: Self.doublingArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func doubleSucceeds(
        multiplicand: String,
        product: String
    ) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let product: Decimal128 = try #require(Decimal128(product))
        var result: Decimal128 = multiplicand
        result.double()
        #expect(result == product)
    }
}

extension Decimal128MultipliableTests {
    @Test(
        "Multiplication is commutative",
        arguments: Self.multiplicationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func multiplicationIsCommutative(
        multiplicand: String,
        multiplier: String,
        product _: String
    ) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let multiplier: Decimal128.Multiplier = try #require(Decimal128(multiplier))
        let result: Decimal128 = multiplicand * multiplier
        #expect(result == multiplier * multiplicand)
    }
}

// MARK: - NaN

extension Decimal128MultipliableTests {
    @Test(
        "NaN multiple predicate follows floating-point rules",
        arguments: [
            "0",
            "-0",
            "2",
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func nanMultiplePredicateFollowsFloatingPointRules(other: String) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let firstResult: Bool = Decimal128.nan.isMultiple(of: other)
        #expect(firstResult == false)
        let secondResult: Bool = other.isMultiple(of: .nan)
        #expect(secondResult == false)
    }

    @Test(
        "Multiplying positive zero by infinity returns NaN",
        arguments: [
            ("0", "infinity"),
            ("0", "-infinity"),
            ("infinity", "0"),
            ("-infinity", "0")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func multiplyingPositiveZeroByInfinityReturnsNaN(
        multiplicand: String,
        multiplier: String
    ) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let multiplier: Decimal128.Multiplier = try #require(Decimal128(multiplier))
        let result: Decimal128 = multiplicand * multiplier
        #expect(result.isNaN == true)
    }

    @Test(
        "Multiplying negative zero by infinity returns NaN",
        arguments: [
            ("-0", "infinity"),
            ("-0", "-infinity"),
            ("infinity", "-0"),
            ("-infinity", "-0")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func multiplyingNegativeZeroByInfinityReturnsNaN(
        multiplicand: String,
        multiplier: String
    ) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let multiplier: Decimal128.Multiplier = try #require(Decimal128(multiplier))
        let result: Decimal128 = multiplicand * multiplier
        #expect(result.isNaN == true)
    }

    @Test(
        "Multiplying NaN returns NaN",
        arguments: [
            "nan",
            "0",
            "-0",
            "1",
            "-1",
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func multiplyingNaNReturnsNaN(multiplier: String) throws {
        let multiplier: Decimal128.Multiplier = try #require(Decimal128(multiplier))
        let result: Decimal128 = Decimal128.nan * multiplier
        #expect(result.isNaN == true)
    }

    @Test(
        "Multiplying by NaN returns NaN",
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
    internal func multiplyingByNaNReturnsNaN(multiplicand: String) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let result: Decimal128 = multiplicand * Decimal128.nan
        #expect(result.isNaN == true)
    }
}

// MARK: - Negative Infinity

extension Decimal128MultipliableTests {
    @Test(
        "Negative infinity multiple predicate follows floating-point rules",
        arguments: [
            "0",
            "-0",
            "2",
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityMultiplePredicateFollowsFloatingPointRules(other: String) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let result: Bool = Decimal128.negativeInfinity.isMultiple(of: other)
        #expect(result == false)
    }

    @Test(
        "Multiplying negative infinity follows floating-point rules",
        arguments: [
            ("infinity", "-infinity"),
            ("-infinity", "infinity"),
            ("1", "-infinity"),
            ("-1", "infinity")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func multiplyingNegativeInfinityFollowsFloatingPointRules(
        multiplier: String,
        product: String
    ) throws {
        let multiplier: Decimal128.Multiplier = try #require(Decimal128(multiplier))
        let product: Decimal128 = try #require(Decimal128(product))
        let result: Decimal128 = Decimal128.negativeInfinity * multiplier
        #expect(result == product)
    }
}

// MARK: - Negative One

extension Decimal128MultipliableTests {
    @Test(
        "Multiplying by negative one returns opposite value",
        arguments: [
            ("2", "-2"),
            ("3", "-3"),
            ("-2", "2"),
            ("-3", "3"),
            ("0.5", "-0.5"),
            ("1.5", "-1.5"),
            ("-0.5", "0.5"),
            ("-1.5", "1.5")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func multiplyingByNegativeOneReturnsOppositeValue(
        multiplicand: String,
        product: String
    ) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let product: Decimal128 = try #require(Decimal128(product))
        let result: Decimal128 = multiplicand * -1
        #expect(result == product)
    }
}

// MARK: - Negative Zero

extension Decimal128MultipliableTests {
    @Test(
        "Is multiple of negative zero returns false",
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
    internal func isMultipleOfNegativeZeroReturnsFalse(multiplicand: String) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let result: Bool = multiplicand.isMultiple(of: Decimal128.negativeZero)
        #expect(result == false)
    }

    @Test(
        "Negative zero multiple predicate follows floating-point rules",
        arguments: [
            ("0", true),
            ("-0", true),
            ("2", true),
            ("infinity", true),
            ("-infinity", true)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroMultiplePredicateFollowsFloatingPointRules(
        other: String,
        expected: Bool
    ) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let result: Bool = Decimal128.negativeZero.isMultiple(of: other)
        #expect(result == expected)
    }

    @Test(
        "Multiplying negative zero follows floating-point rules",
        arguments: [
            ("0", "-0"),
            ("-0", "0"),
            ("1", "-0"),
            ("-1", "0")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func multiplyingNegativeZeroFollowsFloatingPointRules(
        multiplier: String,
        product: String
    ) throws {
        let multiplier: Decimal128.Multiplier = try #require(Decimal128(multiplier))
        let product: Decimal128 = try #require(Decimal128(product))
        let result: Decimal128 = Decimal128.negativeZero * multiplier
        #expect(result == product)
        #expect(result.sign == product.sign)
    }
}

// MARK: - Positive Infinity

extension Decimal128MultipliableTests {
    @Test(
        "Positive infinity multiple predicate follows floating-point rules",
        arguments: [
            "0",
            "-0",
            "2",
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinityMultiplePredicateFollowsFloatingPointRules(other: String) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let result: Bool = Decimal128.infinity.isMultiple(of: other)
        #expect(result == false)
    }

    @Test(
        "Multiplying positive infinity follows floating-point rules",
        arguments: [
            ("infinity", "infinity"),
            ("-infinity", "-infinity"),
            ("1", "infinity"),
            ("-1", "-infinity")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func multiplyingPositiveInfinityFollowsFloatingPointRules(
        multiplier: String,
        product: String
    ) throws {
        let multiplier: Decimal128.Multiplier = try #require(Decimal128(multiplier))
        let product: Decimal128 = try #require(Decimal128(product))
        let result: Decimal128 = Decimal128.infinity * multiplier
        #expect(result == product)
    }
}

// MARK: - Positive One

extension Decimal128MultipliableTests {
    @Test(
        "Multiplying by positive one preserves multiplicand",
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
    internal func multiplyingByPositiveOnePreservesMultiplicand(multiplicand: String) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let result: Decimal128 = multiplicand * 1
        #expect(result == multiplicand)
    }
}

// MARK: - Positive Zero

extension Decimal128MultipliableTests {
    @Test(
        "Is multiple of positive zero returns false",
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
    internal func isMultipleOfPositiveZeroReturnsFalse(multiplicand: String) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let result: Bool = multiplicand.isMultiple(of: Decimal128.zero)
        #expect(result == false)
    }

    @Test(
        "Multiplying by positive zero returns positive or negative zero",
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
    internal func multiplyingByPositiveZeroReturnsPositiveOrNegativeZero(multiplicand: String) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let result: Decimal128 = multiplicand * Decimal128.zero
        #expect(result == Decimal128.zero)
    }

    @Test(
        "Positive zero multiple predicate follows floating-point rules",
        arguments: [
            ("0", true),
            ("-0", true),
            ("2", true),
            ("infinity", true),
            ("-infinity", true)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroMultiplePredicateFollowsFloatingPointRules(
        other: String,
        expected: Bool
    ) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let result: Bool = Decimal128.zero.isMultiple(of: other)
        #expect(result == expected)
    }

    @Test(
        "Multiplying positive zero follows floating-point rules",
        arguments: [
            ("0", "0"),
            ("-0", "-0"),
            ("1", "0"),
            ("-1", "-0")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func multiplyingPositiveZeroFollowsFloatingPointRules(
        multiplier: String,
        product: String
    ) throws {
        let multiplier: Decimal128.Multiplier = try #require(Decimal128(multiplier))
        let product: Decimal128 = try #require(Decimal128(product))
        let result: Decimal128 = Decimal128.zero * multiplier
        #expect(result == product)
        #expect(result.sign == product.sign)
    }
}

// MARK: - Signaling NaN

extension Decimal128MultipliableTests {
    @Test(
        "Signaling NaN multiple predicate follows floating-point rules",
        arguments: [
            "0",
            "-0",
            "2",
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNMultiplePredicateFollowsFloatingPointRules(other: String) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let firstResult: Bool = Decimal128.signalingNaN.isMultiple(of: other)
        #expect(firstResult == false)
        let secondResult: Bool = other.isMultiple(of: .signalingNaN)
        #expect(secondResult == false)
    }

    @Test(
        "Multiplying signaling NaN returns NaN",
        arguments: [
            "snan",
            "0",
            "-0",
            "1",
            "-1",
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func multiplyingSignalingNaNReturnsNaN(multiplier: String) throws {
        let multiplier: Decimal128.Multiplier = try #require(Decimal128(multiplier))
        let result: Decimal128 = Decimal128.signalingNaN * multiplier
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }

    @Test(
        "Multiplying by signaling NaN returns NaN",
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
    internal func multiplyingBySignalingNaNReturnsNaN(multiplicand: String) throws {
        let multiplicand: Decimal128 = try #require(Decimal128(multiplicand))
        let result: Decimal128 = multiplicand * Decimal128.signalingNaN
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }
}
