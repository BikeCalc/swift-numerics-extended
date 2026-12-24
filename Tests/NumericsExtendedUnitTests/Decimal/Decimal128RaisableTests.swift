// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 Raisable Tests")
internal struct Decimal128RaisableTests {
    internal init() {}

    private static let exponentiationArguments: Array<(String, Int, String)> = [
        ("2", 2, "4"),
        ("2", 3, "8"),
        ("2", -2, "0.25"),
        ("2", -3, "0.125"),
        ("-2", 2, "4"),
        ("-2", 3, "-8"),
        ("-2", -2, "0.25"),
        ("-2", -3, "-0.125"),
        ("1", -2, "1"),
        ("1", -3, "1"),
        ("-1", -2, "1"),
        ("-1", -3, "-1"),
        ("0.5", 2, "0.25"),
        ("0.5", 3, "0.125"),
        ("0.5", -2, "4"),
        ("0.5", -3, "8"),
        ("-0.5", 2, "0.25"),
        ("-0.5", 3, "-0.125"),
        ("-0.5", -2, "4"),
        ("-0.5", -3, "-8")
    ]

    private static let squaringArguments: Array<(String, String)> = [
        ("2", "4"),
        ("3", "9"),
        ("-2", "4"),
        ("-3", "9"),
        ("0.5", "0.25"),
        ("1.5", "2.25"),
        ("-0.5", "0.25"),
        ("-1.5", "2.25")
    ]

    private static let cubingArguments: Array<(String, String)> = [
        ("2", "8"),
        ("3", "27"),
        ("-2", "-8"),
        ("-3", "-27"),
        ("0.5", "0.125"),
        ("1.5", "3.375"),
        ("-0.5", "-0.125"),
        ("-1.5", "-3.375")
    ]

    @Test(
        "Is power of",
        arguments: [
            ("4", "2", true),
            ("6", "2", false),
            ("8", "2", true),
            ("9", "2", false),
            ("4", "-2", true),
            ("-8", "-2", true),
            ("6", "-2", false),
            ("0.25", "2", true),
            ("4", "0.5", true),
            ("-0.125", "-2", true),
            ("0.2", "2", false)
        ] as Array<(String, String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func isPowerOf(
        value: String,
        other: String,
        expected: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let other: Decimal128 = try #require(Decimal128(other))
        let result: Bool = value.isPower(of: other)
        #expect(result == expected)
    }

    @Test(
        "Exponentiation succeeds",
        arguments: Self.exponentiationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func exponentiationSucceeds(
        base: String,
        exponent: Int,
        power: String
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let power: Decimal128 = try #require(Decimal128(power))
        let result: Decimal128 = base ** exponent
        #expect(result == power)
    }

    @Test(
        "Exponentiation equal succeeds",
        arguments: Self.exponentiationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func exponentiationEqualSucceeds(
        base: String,
        exponent: Int,
        power: String
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let power: Decimal128 = try #require(Decimal128(power))
        var result: Decimal128 = base
        result **= exponent
        #expect(result == power)
    }

    @Test(
        "Raising to succeeds",
        arguments: Self.exponentiationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func raisingToSucceeds(
        base: String,
        exponent: Int,
        power: String
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let power: Decimal128 = try #require(Decimal128(power))
        let result: Decimal128 = try base.raising(to: exponent)
        #expect(result == power)
    }

    @Test(
        "Raise to succeeds",
        arguments: Self.exponentiationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func raiseToSucceeds(
        base: String,
        exponent: Int,
        power: String
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let power: Decimal128 = try #require(Decimal128(power))
        var result: Decimal128 = base
        try result.raise(to: exponent)
        #expect(result == power)
    }

    @Test(
        "Squared succeeds",
        arguments: Self.squaringArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func squaredSucceeds(
        base: String,
        power: String
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let power: Decimal128 = try #require(Decimal128(power))
        let result: Decimal128 = base.squared()
        #expect(result == power)
    }

    @Test(
        "Square succeeds",
        arguments: Self.squaringArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func squareSucceeds(
        base: String,
        power: String
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let power: Decimal128 = try #require(Decimal128(power))
        var result: Decimal128 = base
        result.square()
        #expect(result == power)
    }

    @Test(
        "Cubed succeeds",
        arguments: Self.cubingArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func cubedSucceeds(
        base: String,
        power: String
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let power: Decimal128 = try #require(Decimal128(power))
        let result: Decimal128 = base.cubed()
        #expect(result == power)
    }

    @Test(
        "Cube succeeds",
        arguments: Self.cubingArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func cubeSucceeds(
        base: String,
        power: String
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let power: Decimal128 = try #require(Decimal128(power))
        var result: Decimal128 = base
        result.cube()
        #expect(result == power)
    }
}

extension Decimal128RaisableTests {
    @Test(
        "Exponentiation is not commutative",
        arguments: [
            ("2", 3),
            ("3", 2),
            ("-2", 3),
            ("0.5", 2),
            ("2", -2)
        ] as Array<(String, Int)>
    )
    @available(anyAppleOS 26.0, *)
    internal func exponentiationIsNotCommutative(
        base: String,
        exponent: Int
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let result: Decimal128 = base ** exponent
        let reversedResult: Decimal128 = Decimal128(exponent) ** Decimal128.Exponent(base)
        #expect(result != reversedResult)
    }
}

// MARK: - NaN

extension Decimal128RaisableTests {
    @Test("NaN power predicate follows floating-point rules")
    @available(anyAppleOS 26.0, *)
    internal func nanPowerPredicateFollowsFloatingPointRules() {
        let firstResult: Bool = Decimal128(1).isPower(of: Decimal128.nan)
        #expect(firstResult == true)
        let secondResult: Bool = Decimal128(2).isPower(of: Decimal128.nan)
        #expect(secondResult == false)
        let thirdResult: Bool = Decimal128.nan.isPower(of: 2)
        #expect(thirdResult == false)
    }

    @Test(
        "NaN raised to nonzero exponent returns NaN",
        arguments: [
            ("nan", 1),
            ("nan", 2),
            ("nan", -1)
        ] as Array<(String, Int)>
    )
    @available(anyAppleOS 26.0, *)
    internal func nanRaisedToNonzeroExponentReturnsNaN(
        base: String,
        exponent: Int
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let result: Decimal128 = base ** exponent
        #expect(result.isNaN == true)
    }

    @Test("NaN raised to positive zero returns one")
    @available(anyAppleOS 26.0, *)
    internal func nanRaisedToPositiveZeroReturnsOne() {
        let result: Decimal128 = Decimal128.nan ** Decimal128.Exponent.zero
        #expect(result == 1)
    }

    @Test("NaN raised to negative zero returns one")
    @available(anyAppleOS 26.0, *)
    internal func nanRaisedToNegativeZeroReturnsOne() {
        let result: Decimal128 = Decimal128.nan ** Decimal128.Exponent.negativeZero
        #expect(result == 1)
    }
}

// MARK: - Negative Infinity

extension Decimal128RaisableTests {
    @Test(
        "Negative infinity base power predicate follows floating-point rules",
        arguments: [
            ("0", true),
            ("-0", true),
            ("1", true),
            ("2", false),
            ("infinity", true),
            ("-infinity", true)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityBasePowerPredicateFollowsFloatingPointRules(
        value: String,
        expected: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Bool = value.isPower(of: Decimal128.negativeInfinity)
        #expect(result == expected)
    }

    @Test(
        "Negative infinity exponentiation follows parity rule",
        arguments: [
            ("-infinity", 0, "1"),
            ("-infinity", 1, "-infinity"),
            ("-infinity", 2, "infinity"),
            ("-infinity", -1, "-0"),
            ("-infinity", -2, "0")
        ] as Array<(String, Int, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityExponentiationFollowsParityRule(
        base: String,
        exponent: Int,
        power: String
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let power: Decimal128 = try #require(Decimal128(power))
        let result: Decimal128 = base ** exponent
        #expect(result == power)
    }

    @Test(
        "Negative infinity exponentiation preserves negative zero sign",
        arguments: [
            ("-infinity", -1),
            ("-infinity", -3)
        ] as Array<(String, Int)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityExponentiationPreservesNegativeZeroSign(
        base: String,
        exponent: Int
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let result: Decimal128 = base ** exponent
        #expect(result == Decimal128.zero)
        #expect(result.sign == .minus)
    }
}

// MARK: - Negative One

extension Decimal128RaisableTests {
    @Test(
        "Raising to negative one returns reciprocal",
        arguments: [
            ("1", "1"),
            ("-1", "-1"),
            ("2", "0.5"),
            ("-2", "-0.5"),
            ("0.5", "2"),
            ("-0.5", "-2")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func raisingToNegativeOneReturnsReciprocal(
        base: String,
        power: String
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let power: Decimal128 = try #require(Decimal128(power))
        let result: Decimal128 = base ** -1
        #expect(result == power)
    }

    @Test(
        "Negative one base exponentiation follows parity rule",
        arguments: [
            (0, "1"),
            (1, "-1"),
            (2, "1"),
            (3, "-1"),
            (-2, "1"),
            (-3, "-1")
        ] as Array<(Int, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeOneBaseExponentiationFollowsParityRule(
        exponent: Int,
        power: String
    ) throws {
        let power: Decimal128 = try #require(Decimal128(power))
        let result: Decimal128 = Decimal128(-1) ** exponent
        #expect(result == power)
    }

    @Test(
        "Negative one base power predicate follows signed rules",
        arguments: [
            ("1", true),
            ("-1", true),
            ("2", false)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeOneBasePowerPredicateFollowsSignedRules(
        value: String,
        expected: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Bool = value.isPower(of: -1)
        #expect(result == expected)
    }
}

// MARK: - Negative Zero

extension Decimal128RaisableTests {
    @Test(
        "Raising to negative zero returns one",
        arguments: [
            "0",
            "-0",
            "1",
            "-1",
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
    internal func raisingToNegativeZeroReturnsOne(base: String) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let result: Decimal128 = base ** Decimal128.Exponent.negativeZero
        #expect(result == 1)
    }

    @Test(
        "Negative zero base power predicate follows floating-point rules",
        arguments: [
            ("0", true),
            ("-0", true),
            ("1", true),
            ("2", false),
            ("infinity", true),
            ("-infinity", true)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroBasePowerPredicateFollowsFloatingPointRules(
        value: String,
        expected: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Bool = value.isPower(of: .negativeZero)
        #expect(result == expected)
    }

    @Test(
        "Negative zero base exponentiation follows parity rule",
        arguments: [
            ("-0", 0, "1"),
            ("-0", 1, "-0"),
            ("-0", 2, "0"),
            ("-0", -1, "-infinity"),
            ("-0", -2, "infinity")
        ] as Array<(String, Int, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroBaseExponentiationFollowsParityRule(
        base: String,
        exponent: Int,
        power: String
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let power: Decimal128 = try #require(Decimal128(power))
        let result: Decimal128 = base ** exponent
        #expect(result == power)
    }

    @Test(
        "Negative zero base exponentiation preserves negative zero sign",
        arguments: [
            ("-0", 1),
            ("-0", 3)
        ] as Array<(String, Int)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroBaseExponentiationPreservesNegativeZeroSign(
        base: String,
        exponent: Int
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let result: Decimal128 = base ** exponent
        #expect(result == Decimal128.zero)
        #expect(result.sign == .minus)
    }
}

// MARK: - Positive Infinity

extension Decimal128RaisableTests {
    @Test(
        "Positive infinity base power predicate follows floating-point rules",
        arguments: [
            ("0", true),
            ("-0", true),
            ("1", true),
            ("2", false),
            ("infinity", true),
            ("-infinity", false)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinityBasePowerPredicateFollowsFloatingPointRules(
        value: String,
        expected: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Bool = value.isPower(of: Decimal128.infinity)
        #expect(result == expected)
    }

    @Test(
        "Positive infinity exponentiation follows reciprocal rules",
        arguments: [
            ("infinity", 0, "1"),
            ("infinity", 1, "infinity"),
            ("infinity", -1, "0")
        ] as Array<(String, Int, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinityExponentiationFollowsReciprocalRules(
        base: String,
        exponent: Int,
        power: String
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let power: Decimal128 = try #require(Decimal128(power))
        let result: Decimal128 = base ** exponent
        #expect(result == power)
    }
}

// MARK: - Positive One

extension Decimal128RaisableTests {
    @Test(
        "Raising to positive one preserves base",
        arguments: [
            "0",
            "-0",
            "1",
            "-1",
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
    internal func raisingToPositiveOnePreservesBase(base: String) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let result: Decimal128 = base ** 1
        #expect(result == base)
    }

    @Test(
        "Positive one base exponentiation returns positive one",
        arguments: [
            0,
            1,
            2,
            3,
            -2,
            -3
        ] as Array<Int>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveOneBaseExponentiationReturnsPositiveOne(exponent: Int) {
        let result: Decimal128 = Decimal128(1) ** exponent
        #expect(result == 1)
    }

    @Test(
        "Positive one base power predicate follows identity rule",
        arguments: [
            ("1", true),
            ("2", false)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveOneBasePowerPredicateFollowsIdentityRule(
        value: String,
        expected: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Bool = value.isPower(of: 1)
        #expect(result == expected)
    }
}

// MARK: - Positive Zero

extension Decimal128RaisableTests {
    @Test(
        "Raising to positive zero returns one",
        arguments: [
            "0",
            "-0",
            "1",
            "-1",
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
    internal func raisingToPositiveZeroReturnsOne(base: String) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let result: Decimal128 = base ** Decimal128.Exponent.zero
        #expect(result == 1)
    }

    @Test(
        "Positive zero base power predicate follows floating-point rules",
        arguments: [
            ("0", true),
            ("-0", true),
            ("1", true),
            ("2", false),
            ("infinity", true),
            ("-infinity", false)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroBasePowerPredicateFollowsFloatingPointRules(
        value: String,
        expected: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Bool = value.isPower(of: Decimal128.zero)
        #expect(result == expected)
    }

    @Test(
        "Positive zero base exponentiation follows floating-point rules",
        arguments: [
            ("0", 0, "1"),
            ("0", 1, "0"),
            ("0", 2, "0"),
            ("0", -1, "infinity")
        ] as Array<(String, Int, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroBaseExponentiationFollowsFloatingPointRules(
        base: String,
        exponent: Int,
        power: String
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let power: Decimal128 = try #require(Decimal128(power))
        let result: Decimal128 = base ** exponent
        #expect(result == power)
    }
}

// MARK: - Signaling NaN

extension Decimal128RaisableTests {
    @Test("Signaling NaN power predicate follows floating-point rules")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNPowerPredicateFollowsFloatingPointRules() {
        let firstResult: Bool = Decimal128(1).isPower(of: Decimal128.signalingNaN)
        #expect(firstResult == true)
        let secondResult: Bool = Decimal128(2).isPower(of: Decimal128.signalingNaN)
        #expect(secondResult == false)
        let thirdResult: Bool = Decimal128.signalingNaN.isPower(of: 2)
        #expect(thirdResult == false)
    }

    @Test(
        "Signaling NaN raised to nonzero exponent returns NaN",
        arguments: [
            ("snan", 1),
            ("snan", 2),
            ("snan", -1)
        ] as Array<(String, Int)>
    )
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNRaisedToNonzeroExponentReturnsNaN(
        base: String,
        exponent: Int
    ) throws {
        let base: Decimal128 = try #require(Decimal128(base))
        let result: Decimal128 = base ** exponent
        #expect(result.isNaN == true)

        // An exponent of 1 returns the base unchanged, preserving its signaling state.
        #expect(result.isSignalingNaN == (exponent == 1))
    }

    @Test("Signaling NaN raised to positive zero returns one")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNRaisedToPositiveZeroReturnsOne() {
        let result: Decimal128 = Decimal128.signalingNaN ** Decimal128.Exponent.zero
        #expect(result == 1)
    }

    @Test("Signaling NaN raised to negative zero returns one")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNRaisedToNegativeZeroReturnsOne() {
        let result: Decimal128 = Decimal128.signalingNaN ** Decimal128.Exponent.negativeZero
        #expect(result == 1)
    }
}
