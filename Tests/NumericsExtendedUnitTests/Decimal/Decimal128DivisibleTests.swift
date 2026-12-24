// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 Divisible Tests")
internal struct Decimal128DivisibleTests {
    internal init() {}

    private static let divisionArguments: Array<(String, String, String)> = [
        ("6", "2", "3"),
        ("6", "3", "2"),
        ("-6", "2", "-3"),
        ("-6", "-3", "2"),
        ("1.5", "0.5", "3"),
        ("3.75", "1.5", "2.5"),
        ("-1.5", "0.5", "-3"),
        ("-3.75", "-1.5", "2.5")
    ]

    private static let remainderArguments: Array<(String, String, String)> = [
        ("4", "2", "0"),
        ("5", "2", "1"),
        ("5", "-2", "1"),
        ("-5", "2", "-1"),
        ("-5", "-2", "-1"),
        ("1.5", "0.5", "0"),
        ("1.75", "0.5", "0.25"),
        ("-1.75", "0.5", "-0.25"),
        ("-1.75", "-0.5", "-0.25")
    ]

    private static let halvingArguments: Array<(String, String)> = [
        ("6", "3"),
        ("4", "2"),
        ("-6", "-3"),
        ("-4", "-2"),
        ("1.5", "0.75"),
        ("3.75", "1.875"),
        ("-1.5", "-0.75"),
        ("-3.75", "-1.875")
    ]

    @Test(
        "Is divisible by",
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
    internal func isDivisibleBy(
        dividend: String,
        divisor: String,
        expected: Bool
    ) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let divisor: Decimal128 = try #require(Decimal128(divisor))
        let result: Bool = dividend.isDivisible(by: divisor)
        #expect(result == expected)
    }

    @Test(
        "Is factor of",
        arguments: [
            ("3", "6", true),
            ("3", "7", false),
            ("3", "-6", true),
            ("3", "-7", false),
            ("0.5", "1.5", true),
            ("2.5", "1.5", false),
            ("0.5", "-1.5", true),
            ("2.5", "-1.5", false)
        ] as Array<(String, String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func isFactorOf(
        factor: String,
        value: String,
        expected: Bool
    ) throws {
        let factor: Decimal128 = try #require(Decimal128(factor))
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Bool = factor.isFactor(of: value)
        #expect(result == expected)
    }

    @Test(
        "Division succeeds",
        arguments: Self.divisionArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func divisionSucceeds(
        dividend: String,
        divisor: String,
        quotient: String
    ) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let divisor: Decimal128.Divisor = try #require(Decimal128(divisor))
        let quotient: Decimal128 = try #require(Decimal128(quotient))
        let result: Decimal128 = dividend / divisor
        #expect(result == quotient)
    }

    @Test(
        "Division equal succeeds",
        arguments: Self.divisionArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func divisionEqualSucceeds(
        dividend: String,
        divisor: String,
        quotient: String
    ) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let divisor: Decimal128.Divisor = try #require(Decimal128(divisor))
        let quotient: Decimal128 = try #require(Decimal128(quotient))
        var result: Decimal128 = dividend
        result /= divisor
        #expect(result == quotient)
    }

    @Test(
        "Remainder succeeds",
        arguments: Self.remainderArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func remainderSucceeds(
        dividend: String,
        divisor: String,
        remainder: String
    ) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let divisor: Decimal128.RemainderDivisor = try #require(Decimal128(divisor))
        let remainder: Decimal128 = try #require(Decimal128(remainder))
        let result: Decimal128 = dividend % divisor
        #expect(result == remainder)
    }

    @Test(
        "Remainder equal succeeds",
        arguments: Self.remainderArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func remainderEqualSucceeds(
        dividend: String,
        divisor: String,
        remainder: String
    ) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let divisor: Decimal128.RemainderDivisor = try #require(Decimal128(divisor))
        let remainder: Decimal128 = try #require(Decimal128(remainder))
        var result: Decimal128 = dividend
        result %= divisor
        #expect(result == remainder)
    }

    @Test(
        "Dividing by succeeds",
        arguments: Self.divisionArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func dividingBySucceeds(
        dividend: String,
        divisor: String,
        quotient: String
    ) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let divisor: Decimal128.Divisor = try #require(Decimal128(divisor))
        let quotient: Decimal128 = try #require(Decimal128(quotient))
        let result: Decimal128 = try dividend.dividing(by: divisor)
        #expect(result == quotient)
    }

    @Test(
        "Divide by succeeds",
        arguments: Self.divisionArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func divideBySucceeds(
        dividend: String,
        divisor: String,
        quotient: String
    ) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let divisor: Decimal128.Divisor = try #require(Decimal128(divisor))
        let quotient: Decimal128 = try #require(Decimal128(quotient))
        var result: Decimal128 = dividend
        try result.divide(by: divisor)
        #expect(result == quotient)
    }

    @Test(
        "Halved succeeds",
        arguments: Self.halvingArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func halvedSucceeds(
        dividend: String,
        quotient: String
    ) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let quotient: Decimal128 = try #require(Decimal128(quotient))
        let result: Decimal128 = dividend.halved()
        #expect(result == quotient)
    }

    @Test(
        "Halve succeeds",
        arguments: Self.halvingArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func halveSucceeds(
        dividend: String,
        quotient: String
    ) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let quotient: Decimal128 = try #require(Decimal128(quotient))
        var result: Decimal128 = dividend
        result.halve()
        #expect(result == quotient)
    }
}

extension Decimal128DivisibleTests {
    @Test(
        "Division is not commutative",
        arguments: Self.divisionArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func divisionIsNotCommutative(
        dividend: String,
        divisor: String,
        quotient _: String
    ) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let divisor: Decimal128.Divisor = try #require(Decimal128(divisor))
        let result: Decimal128 = dividend / divisor
        #expect(result != divisor / dividend)
    }
}

// MARK: - NaN

extension Decimal128DivisibleTests {
    @Test(
        "NaN divisibility follows floating-point rules",
        arguments: [
            "0",
            "-0",
            "2",
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func nanDivisibilityFollowsFloatingPointRules(other: String) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let isDivisibleResult: Bool = Decimal128.nan.isDivisible(by: other)
        #expect(isDivisibleResult == false)
        let isFactorResult: Bool = Decimal128.nan.isFactor(of: other)
        #expect(isFactorResult == false)
    }

    @Test(
        "Dividing positive zero by positive or negative zero returns NaN",
        arguments: [
            "0",
            "-0"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func dividingPositiveZeroByPositiveOrNegativeZeroReturnsNaN(divisor: String) throws {
        let divisor: Decimal128.Divisor = try #require(Decimal128(divisor))
        let result: Decimal128 = Decimal128.zero / divisor
        #expect(result.isNaN == true)
    }

    @Test(
        "Dividing negative zero by positive or negative zero returns NaN",
        arguments: [
            "0",
            "-0"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func dividingNegativeZeroByPositiveOrNegativeZeroReturnsNaN(divisor: String) throws {
        let divisor: Decimal128.Divisor = try #require(Decimal128(divisor))
        let result: Decimal128 = Decimal128.negativeZero / divisor
        #expect(result.isNaN == true)
    }

    @Test(
        "Dividing positive infinity by infinity returns NaN",
        arguments: [
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func dividingPositiveInfinityByInfinityReturnsNaN(divisor: String) throws {
        let divisor: Decimal128.Divisor = try #require(Decimal128(divisor))
        let result: Decimal128 = Decimal128.infinity / divisor
        #expect(result.isNaN == true)
    }

    @Test(
        "Dividing negative infinity by infinity returns NaN",
        arguments: [
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func dividingNegativeInfinityByInfinityReturnsNaN(divisor: String) throws {
        let divisor: Decimal128.Divisor = try #require(Decimal128(divisor))
        let result: Decimal128 = Decimal128.negativeInfinity / divisor
        #expect(result.isNaN == true)
    }

    @Test(
        "Dividing NaN returns NaN",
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
    internal func dividingNaNReturnsNaN(divisor: String) throws {
        let divisor: Decimal128.Divisor = try #require(Decimal128(divisor))
        let result: Decimal128 = Decimal128.nan / divisor
        #expect(result.isNaN == true)
    }

    @Test(
        "Dividing by NaN returns NaN",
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
    internal func dividingByNaNReturnsNaN(dividend: String) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let result: Decimal128 = dividend / Decimal128.nan
        #expect(result.isNaN == true)
    }

    @Test(
        "Remainder of positive infinity returns NaN",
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
    internal func remainderOfPositiveInfinityReturnsNaN(divisor: String) throws {
        let divisor: Decimal128.RemainderDivisor = try #require(Decimal128(divisor))
        let result: Decimal128 = Decimal128.infinity % divisor
        #expect(result.isNaN == true)
    }

    @Test(
        "Remainder of negative infinity returns NaN",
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
    internal func remainderOfNegativeInfinityReturnsNaN(divisor: String) throws {
        let divisor: Decimal128.RemainderDivisor = try #require(Decimal128(divisor))
        let result: Decimal128 = Decimal128.negativeInfinity % divisor
        #expect(result.isNaN == true)
    }

    @Test(
        "Remainder by positive zero returns NaN",
        arguments: [
            "1",
            "-1"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func remainderByPositiveZeroReturnsNaN(dividend: String) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let result: Decimal128 = dividend % Decimal128.zero
        #expect(result.isNaN == true)
    }

    @Test(
        "Remainder by negative zero returns NaN",
        arguments: [
            "1",
            "-1"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func remainderByNegativeZeroReturnsNaN(dividend: String) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let result: Decimal128 = dividend % Decimal128.negativeZero
        #expect(result.isNaN == true)
    }

    @Test(
        "Remainder of NaN returns NaN",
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
    internal func remainderOfNaNReturnsNaN(divisor: String) throws {
        let divisor: Decimal128.RemainderDivisor = try #require(Decimal128(divisor))
        let result: Decimal128 = Decimal128.nan % divisor
        #expect(result.isNaN == true)
    }

    @Test(
        "Remainder by NaN returns NaN",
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
    internal func remainderByNaNReturnsNaN(dividend: String) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let result: Decimal128 = dividend % Decimal128.nan
        #expect(result.isNaN == true)
    }
}

// MARK: - Negative Infinity

extension Decimal128DivisibleTests {
    @Test(
        "Negative infinity divisibility follows floating-point rules",
        arguments: [
            "0",
            "-0",
            "2",
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityDivisibilityFollowsFloatingPointRules(other: String) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let isDivisibleResult: Bool = Decimal128.negativeInfinity.isDivisible(by: other)
        #expect(isDivisibleResult == false)
        let isFactorResult: Bool = Decimal128.negativeInfinity.isFactor(of: other)
        #expect(isFactorResult == false)
    }

    @Test(
        "Dividing negative infinity follows floating-point rules",
        arguments: [
            ("1", "-infinity"),
            ("-1", "infinity")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func dividingNegativeInfinityFollowsFloatingPointRules(
        divisor: String,
        quotient: String
    ) throws {
        let divisor: Decimal128.Divisor = try #require(Decimal128(divisor))
        let quotient: Decimal128 = try #require(Decimal128(quotient))
        let result: Decimal128 = Decimal128.negativeInfinity / divisor
        #expect(result == quotient)
    }

    @Test(
        "Dividing by negative infinity follows floating-point rules",
        arguments: [
            ("1", "-0"),
            ("-1", "0")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func dividingByNegativeInfinityFollowsFloatingPointRules(
        dividend: String,
        quotient: String
    ) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let quotient: Decimal128 = try #require(Decimal128(quotient))
        let result: Decimal128 = dividend / Decimal128.negativeInfinity
        #expect(result == quotient)
        #expect(result.sign == quotient.sign)
    }

    @Test(
        "Remainder by negative infinity preserves dividend",
        arguments: [
            "0.5",
            "-0.5",
            "0",
            "-0"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func remainderByNegativeInfinityPreservesDividend(dividend: String) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let result: Decimal128 = dividend % Decimal128.negativeInfinity
        #expect(result == dividend)
        #expect(result.sign == dividend.sign)
    }
}

// MARK: - Negative One

extension Decimal128DivisibleTests {
    @Test(
        "Dividing by negative one returns opposite value",
        arguments: [
            ("6", "-6"),
            ("4", "-4"),
            ("-6", "6"),
            ("-4", "4"),
            ("1.5", "-1.5"),
            ("3.75", "-3.75"),
            ("-1.5", "1.5"),
            ("-3.75", "3.75")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func dividingByNegativeOneReturnsOppositeValue(
        dividend: String,
        quotient: String
    ) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let quotient: Decimal128 = try #require(Decimal128(quotient))
        let result: Decimal128 = dividend / -1
        #expect(result == quotient)
    }
}

// MARK: - Negative Zero

extension Decimal128DivisibleTests {
    @Test(
        "Remainder by self returns negative zero",
        arguments: [
            "-6",
            "-4",
            "-1.5",
            "-3.75"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func remainderBySelfReturnsNegativeZero(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value % value
        #expect(result == Decimal128.zero)
        #expect(result.sign == .minus)
    }

    @Test(
        "Negative zero divisibility follows floating-point rules",
        arguments: [
            ("0", false, false),
            ("-0", false, false),
            ("2", true, false),
            ("infinity", false, false),
            ("-infinity", false, false)
        ] as Array<(String, Bool, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroDivisibilityFollowsFloatingPointRules(
        other: String,
        isDivisible: Bool,
        isFactor: Bool
    ) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let isDivisibleResult: Bool = Decimal128.negativeZero.isDivisible(by: other)
        #expect(isDivisibleResult == isDivisible)
        let isFactorResult: Bool = Decimal128.negativeZero.isFactor(of: other)
        #expect(isFactorResult == isFactor)
    }

    @Test(
        "Dividing negative zero follows floating-point rules",
        arguments: [
            ("1", "-0"),
            ("-1", "0")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func dividingNegativeZeroFollowsFloatingPointRules(
        divisor: String,
        quotient: String
    ) throws {
        let divisor: Decimal128.Divisor = try #require(Decimal128(divisor))
        let quotient: Decimal128 = try #require(Decimal128(quotient))
        let result: Decimal128 = Decimal128.negativeZero / divisor
        #expect(result == quotient)
        #expect(result.sign == quotient.sign)
    }

    @Test(
        "Dividing by negative zero follows floating-point rules",
        arguments: [
            ("1", "-infinity"),
            ("-1", "infinity")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func dividingByNegativeZeroFollowsFloatingPointRules(
        dividend: String,
        quotient: String
    ) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let quotient: Decimal128 = try #require(Decimal128(quotient))
        let result: Decimal128 = dividend / Decimal128.negativeZero
        #expect(result == quotient)
    }
}

// MARK: - Positive Infinity

extension Decimal128DivisibleTests {
    @Test(
        "Positive infinity divisibility follows floating-point rules",
        arguments: [
            "0",
            "-0",
            "2",
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinityDivisibilityFollowsFloatingPointRules(other: String) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let isDivisibleResult: Bool = Decimal128.infinity.isDivisible(by: other)
        #expect(isDivisibleResult == false)
        let isFactorResult: Bool = Decimal128.infinity.isFactor(of: other)
        #expect(isFactorResult == false)
    }

    @Test(
        "Dividing positive infinity follows floating-point rules",
        arguments: [
            ("1", "infinity"),
            ("-1", "-infinity")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func dividingPositiveInfinityFollowsFloatingPointRules(
        divisor: String,
        quotient: String
    ) throws {
        let divisor: Decimal128.Divisor = try #require(Decimal128(divisor))
        let quotient: Decimal128 = try #require(Decimal128(quotient))
        let result: Decimal128 = Decimal128.infinity / divisor
        #expect(result == quotient)
    }

    @Test(
        "Dividing by positive infinity follows floating-point rules",
        arguments: [
            ("1", "0"),
            ("-1", "-0")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func dividingByPositiveInfinityFollowsFloatingPointRules(
        dividend: String,
        quotient: String
    ) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let quotient: Decimal128 = try #require(Decimal128(quotient))
        let result: Decimal128 = dividend / Decimal128.infinity
        #expect(result == quotient)
        #expect(result.sign == quotient.sign)
    }

    @Test(
        "Remainder by positive infinity preserves dividend",
        arguments: [
            "0.5",
            "-0.5",
            "0",
            "-0"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func remainderByPositiveInfinityPreservesDividend(dividend: String) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let result: Decimal128 = dividend % Decimal128.infinity
        #expect(result == dividend)
        #expect(result.sign == dividend.sign)
    }
}

// MARK: - Positive One

extension Decimal128DivisibleTests {
    @Test(
        "Dividing by positive one preserves dividend",
        arguments: [
            "6",
            "4",
            "-6",
            "-4",
            "1.5",
            "3.75",
            "-1.5",
            "-3.75"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func dividingByPositiveOnePreservesDividend(dividend: String) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let result: Decimal128 = dividend / 1
        #expect(result == dividend)
    }
}

// MARK: - Positive Zero

extension Decimal128DivisibleTests {
    @Test(
        "Remainder by self returns positive zero",
        arguments: [
            "6",
            "4",
            "1.5",
            "3.75"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func remainderBySelfReturnsPositiveZero(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value % value
        #expect(result == Decimal128.zero)
        #expect(result.sign == .plus)
    }

    @Test(
        "Dividing positive zero by nonzero value returns positive or negative zero",
        arguments: [
            "2",
            "-3",
            "3",
            "0.5",
            "1.5",
            "-1.5"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func dividingPositiveZeroByNonzeroValueReturnsPositiveOrNegativeZero(divisor: String) throws {
        let divisor: Decimal128.Divisor = try #require(Decimal128(divisor))
        let result: Decimal128 = Decimal128.zero / divisor
        #expect(result == Decimal128.zero)
    }

    @Test(
        "Positive zero divisibility follows floating-point rules",
        arguments: [
            ("0", false, false),
            ("-0", false, false),
            ("2", true, false),
            ("infinity", false, false),
            ("-infinity", false, false)
        ] as Array<(String, Bool, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroDivisibilityFollowsFloatingPointRules(
        other: String,
        isDivisible: Bool,
        isFactor: Bool
    ) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let isDivisibleResult: Bool = Decimal128.zero.isDivisible(by: other)
        #expect(isDivisibleResult == isDivisible)
        let isFactorResult: Bool = Decimal128.zero.isFactor(of: other)
        #expect(isFactorResult == isFactor)
    }

    @Test(
        "Dividing positive zero follows floating-point rules",
        arguments: [
            ("1", "0"),
            ("-1", "-0")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func dividingPositiveZeroFollowsFloatingPointRules(
        divisor: String,
        quotient: String
    ) throws {
        let divisor: Decimal128.Divisor = try #require(Decimal128(divisor))
        let quotient: Decimal128 = try #require(Decimal128(quotient))
        let result: Decimal128 = Decimal128.zero / divisor
        #expect(result == quotient)
        #expect(result.sign == quotient.sign)
    }

    @Test(
        "Dividing by positive zero follows floating-point rules",
        arguments: [
            ("1", "infinity"),
            ("-1", "-infinity")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func dividingByPositiveZeroFollowsFloatingPointRules(
        dividend: String,
        quotient: String
    ) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let quotient: Decimal128 = try #require(Decimal128(quotient))
        let result: Decimal128 = dividend / Decimal128.zero
        #expect(result == quotient)
    }
}

// MARK: - Signaling NaN

extension Decimal128DivisibleTests {
    @Test(
        "Signaling NaN divisibility follows floating-point rules",
        arguments: [
            "0",
            "-0",
            "2",
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNDivisibilityFollowsFloatingPointRules(other: String) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let isDivisibleResult: Bool = Decimal128.signalingNaN.isDivisible(by: other)
        #expect(isDivisibleResult == false)
        let isFactorResult: Bool = Decimal128.signalingNaN.isFactor(of: other)
        #expect(isFactorResult == false)
    }

    @Test(
        "Dividing signaling NaN returns NaN",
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
    internal func dividingSignalingNaNReturnsNaN(divisor: String) throws {
        let divisor: Decimal128.Divisor = try #require(Decimal128(divisor))
        let result: Decimal128 = Decimal128.signalingNaN / divisor
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }

    @Test(
        "Dividing by signaling NaN returns NaN",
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
    internal func dividingBySignalingNaNReturnsNaN(dividend: String) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let result: Decimal128 = dividend / Decimal128.signalingNaN
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }

    @Test(
        "Remainder of signaling NaN returns NaN",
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
    internal func remainderOfSignalingNaNReturnsNaN(divisor: String) throws {
        let divisor: Decimal128.RemainderDivisor = try #require(Decimal128(divisor))
        let result: Decimal128 = Decimal128.signalingNaN % divisor
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }

    @Test(
        "Remainder by signaling NaN returns NaN",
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
    internal func remainderBySignalingNaNReturnsNaN(dividend: String) throws {
        let dividend: Decimal128 = try #require(Decimal128(dividend))
        let result: Decimal128 = dividend % Decimal128.signalingNaN
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }
}
