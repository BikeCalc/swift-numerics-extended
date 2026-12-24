// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 Comparable Tests")
internal struct Decimal128ComparableTests {
    internal init() {}

    private static let comparisonArguments: Array<(String, String, Bool, Bool, Bool, Bool)> = [
        ("1", "1", false, true, false, true),
        ("-1", "-1", false, true, false, true),
        ("2", "3", true, true, false, false),
        ("3", "2", false, false, true, true),
        ("-2", "3", true, true, false, false),
        ("-3", "-2", true, true, false, false),
        ("0.5", "1.5", true, true, false, false),
        ("1.5", "0.5", false, false, true, true),
        ("-0.5", "1.5", true, true, false, false),
        ("-1.5", "-0.5", true, true, false, false)
    ]

    private static let rangeArguments: Array<(String, String, String)> = [
        ("1", "2", "4"),
        ("2", "2", "4"),
        ("3", "2", "4"),
        ("4", "2", "4"),
        ("5", "2", "4"),
        ("-5", "-4", "-2"),
        ("-4", "-4", "-2"),
        ("-3", "-4", "-2"),
        ("-2", "-4", "-2"),
        ("-1", "-4", "-2"),
        ("0.5", "1", "2"),
        ("1", "1", "2"),
        ("1.5", "1", "2"),
        ("2", "1", "2"),
        ("2.5", "1", "2"),
        ("-2.5", "-2", "-1"),
        ("-2", "-2", "-1"),
        ("-1.5", "-2", "-1"),
        ("-1", "-2", "-1"),
        ("-0.5", "-2", "-1")
    ]

    @Test(
        "Is less than",
        arguments: Self.comparisonArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func isLessThan(
        lhs: String,
        rhs: String,
        isLessExpected: Bool,
        isLessThanOrEqualExpected _: Bool,
        isGreaterExpected _: Bool,
        isGreaterThanOrEqualExpected _: Bool
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let lessThanResult: Bool = lhs < rhs
        #expect(lessThanResult == isLessExpected)
        let isLessResult: Bool = Self.genericIsLess(lhs, rhs)
        #expect(isLessResult == isLessExpected)
    }

    @Test(
        "Is less than or equal",
        arguments: Self.comparisonArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func isLessThanOrEqualTo(
        lhs: String,
        rhs: String,
        isLessExpected _: Bool,
        isLessThanOrEqualExpected: Bool,
        isGreaterExpected _: Bool,
        isGreaterThanOrEqualExpected _: Bool
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let lessThanOrEqualResult: Bool = lhs <= rhs
        #expect(lessThanOrEqualResult == isLessThanOrEqualExpected)
        let isLessThanOrEqualResult: Bool = lhs.isLessThanOrEqual(to: rhs)
        #expect(isLessThanOrEqualResult == isLessThanOrEqualExpected)
    }

    @Test(
        "Is greater than",
        arguments: Self.comparisonArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func isGreaterThan(
        lhs: String,
        rhs: String,
        isLessExpected _: Bool,
        isLessThanOrEqualExpected _: Bool,
        isGreaterExpected: Bool,
        isGreaterThanOrEqualExpected _: Bool
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let greaterThanResult: Bool = lhs > rhs
        #expect(greaterThanResult == isGreaterExpected)
        let isGreaterResult: Bool = lhs.isGreater(than: rhs)
        #expect(isGreaterResult == isGreaterExpected)
    }

    @Test(
        "Is greater than or equal",
        arguments: Self.comparisonArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func isGreaterThanOrEqualTo(
        lhs: String,
        rhs: String,
        isLessExpected _: Bool,
        isLessThanOrEqualExpected _: Bool,
        isGreaterExpected _: Bool,
        isGreaterThanOrEqualExpected: Bool
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let greaterThanOrEqualResult: Bool = lhs >= rhs
        #expect(greaterThanOrEqualResult == isGreaterThanOrEqualExpected)
        let isGreaterThanOrEqualResult: Bool = lhs.isGreaterThanOrEqual(to: rhs)
        #expect(isGreaterThanOrEqualResult == isGreaterThanOrEqualExpected)
    }

    @Test(
        "Is within closed range",
        arguments: Self.rangeArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func isWithinClosedRange(
        value: String,
        lowerBound: String,
        upperBound: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let lowerBound: Decimal128 = try #require(Decimal128(lowerBound))
        let upperBound: Decimal128 = try #require(Decimal128(upperBound))
        let range: ClosedRange<Decimal128> = lowerBound ... upperBound
        let result: Bool = value.isWithin(range)
        #expect(result == range.contains(value))
    }

    @Test(
        "Is within bounds",
        arguments: Self.rangeArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func isWithinBounds(
        value: String,
        lowerBound: String,
        upperBound: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let lowerBound: Decimal128 = try #require(Decimal128(lowerBound))
        let upperBound: Decimal128 = try #require(Decimal128(upperBound))
        let result: Bool = value.isWithin(lowerBound, upperBound) == true
        #expect(result == (value >= lowerBound && value <= upperBound))
    }

    @Test(
        "Is between bounds",
        arguments: Self.rangeArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func isBetweenBounds(
        value: String,
        lowerBound: String,
        upperBound: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let lowerBound: Decimal128 = try #require(Decimal128(lowerBound))
        let upperBound: Decimal128 = try #require(Decimal128(upperBound))
        let result: Bool = value.isBetween(lowerBound, upperBound) == true
        #expect(result == (value > lowerBound && value < upperBound))
    }
}

// MARK: - NaN

extension Decimal128ComparableTests {
    @Test("NaN is outside ordered bounds")
    @available(anyAppleOS 26.0, *)
    internal func nanIsOutsideOrderedBounds() {
        let firstResult: Bool = Decimal128.nan.isWithin(1 ... 2)
        #expect(firstResult == false)
        let secondResult: Bool = Decimal128.nan.isWithin(1, 2)
        #expect(secondResult == false)
        let isBetweenResult: Bool = Decimal128.nan.isBetween(1, 2)
        #expect(isBetweenResult == false)
    }

    @Test(
        "NaN comparison follows floating-point rules",
        arguments: [
            ("nan", "1"),
            ("1", "nan"),
            ("nan", "nan")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func nanComparisonFollowsFloatingPointRules(
        lhs: String,
        rhs: String
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let lessThanResult: Bool = lhs < rhs
        #expect(lessThanResult == false)
        let greaterThanResult: Bool = lhs > rhs
        #expect(greaterThanResult == false)
        let lessThanOrEqualResult: Bool = lhs <= rhs
        #expect(lessThanOrEqualResult == false)
        let greaterThanOrEqualResult: Bool = lhs >= rhs
        #expect(greaterThanOrEqualResult == false)
        let isLessResult: Bool = Self.genericIsLess(lhs, rhs)
        #expect(isLessResult == false)
        let isLessThanOrEqualResult: Bool = lhs.isLessThanOrEqual(to: rhs)
        #expect(isLessThanOrEqualResult == false)
        let isGreaterResult: Bool = lhs.isGreater(than: rhs)
        #expect(isGreaterResult == false)
        let isGreaterThanOrEqualResult: Bool = lhs.isGreaterThanOrEqual(to: rhs)
        #expect(isGreaterThanOrEqualResult == false)
    }
}

// MARK: - Negative Infinity

extension Decimal128ComparableTests {
    @Test(
        "Negative infinity comparison follows floating-point rules",
        arguments: [
            ("-infinity", "-infinity", false, true, false, true),
            ("-infinity", "-1", true, true, false, false),
            ("-infinity", "infinity", true, true, false, false)
        ] as Array<(String, String, Bool, Bool, Bool, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityComparisonFollowsFloatingPointRules(
        lhs: String,
        rhs: String,
        isLessExpected: Bool,
        isLessThanOrEqualExpected: Bool,
        isGreaterExpected: Bool,
        isGreaterThanOrEqualExpected: Bool
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let lessThanResult: Bool = lhs < rhs
        #expect(lessThanResult == isLessExpected)
        let lessThanOrEqualResult: Bool = lhs <= rhs
        #expect(lessThanOrEqualResult == isLessThanOrEqualExpected)
        let greaterThanResult: Bool = lhs > rhs
        #expect(greaterThanResult == isGreaterExpected)
        let greaterThanOrEqualResult: Bool = lhs >= rhs
        #expect(greaterThanOrEqualResult == isGreaterThanOrEqualExpected)
        let isLessResult: Bool = Self.genericIsLess(lhs, rhs)
        #expect(isLessResult == isLessExpected)
        let isLessThanOrEqualResult: Bool = lhs.isLessThanOrEqual(to: rhs)
        #expect(isLessThanOrEqualResult == isLessThanOrEqualExpected)
        let isGreaterResult: Bool = lhs.isGreater(than: rhs)
        #expect(isGreaterResult == isGreaterExpected)
        let isGreaterThanOrEqualResult: Bool = lhs.isGreaterThanOrEqual(to: rhs)
        #expect(isGreaterThanOrEqualResult == isGreaterThanOrEqualExpected)
    }
}

// MARK: - Negative Zero

extension Decimal128ComparableTests {
    @Test(
        "Negative zero comparison follows floating-point rules",
        arguments: [
            ("-0", "-0", false, true, false, true),
            ("-0", "0", false, true, false, true),
            ("-0", "-1", false, false, true, true)
        ] as Array<(String, String, Bool, Bool, Bool, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroComparisonFollowsFloatingPointRules(
        lhs: String,
        rhs: String,
        isLessExpected: Bool,
        isLessThanOrEqualExpected: Bool,
        isGreaterExpected: Bool,
        isGreaterThanOrEqualExpected: Bool
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let lessThanResult: Bool = lhs < rhs
        #expect(lessThanResult == isLessExpected)
        let lessThanOrEqualResult: Bool = lhs <= rhs
        #expect(lessThanOrEqualResult == isLessThanOrEqualExpected)
        let greaterThanResult: Bool = lhs > rhs
        #expect(greaterThanResult == isGreaterExpected)
        let greaterThanOrEqualResult: Bool = lhs >= rhs
        #expect(greaterThanOrEqualResult == isGreaterThanOrEqualExpected)
        let isLessResult: Bool = Self.genericIsLess(lhs, rhs)
        #expect(isLessResult == isLessExpected)
        let isLessThanOrEqualResult: Bool = lhs.isLessThanOrEqual(to: rhs)
        #expect(isLessThanOrEqualResult == isLessThanOrEqualExpected)
        let isGreaterResult: Bool = lhs.isGreater(than: rhs)
        #expect(isGreaterResult == isGreaterExpected)
        let isGreaterThanOrEqualResult: Bool = lhs.isGreaterThanOrEqual(to: rhs)
        #expect(isGreaterThanOrEqualResult == isGreaterThanOrEqualExpected)
    }
}

// MARK: - Positive Infinity

extension Decimal128ComparableTests {
    @Test(
        "Positive infinity comparison follows floating-point rules",
        arguments: [
            ("infinity", "infinity", false, true, false, true),
            ("infinity", "1", false, false, true, true),
            ("infinity", "-infinity", false, false, true, true)
        ] as Array<(String, String, Bool, Bool, Bool, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinityComparisonFollowsFloatingPointRules(
        lhs: String,
        rhs: String,
        isLessExpected: Bool,
        isLessThanOrEqualExpected: Bool,
        isGreaterExpected: Bool,
        isGreaterThanOrEqualExpected: Bool
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let lessThanResult: Bool = lhs < rhs
        #expect(lessThanResult == isLessExpected)
        let lessThanOrEqualResult: Bool = lhs <= rhs
        #expect(lessThanOrEqualResult == isLessThanOrEqualExpected)
        let greaterThanResult: Bool = lhs > rhs
        #expect(greaterThanResult == isGreaterExpected)
        let greaterThanOrEqualResult: Bool = lhs >= rhs
        #expect(greaterThanOrEqualResult == isGreaterThanOrEqualExpected)
        let isLessResult: Bool = Self.genericIsLess(lhs, rhs)
        #expect(isLessResult == isLessExpected)
        let isLessThanOrEqualResult: Bool = lhs.isLessThanOrEqual(to: rhs)
        #expect(isLessThanOrEqualResult == isLessThanOrEqualExpected)
        let isGreaterResult: Bool = lhs.isGreater(than: rhs)
        #expect(isGreaterResult == isGreaterExpected)
        let isGreaterThanOrEqualResult: Bool = lhs.isGreaterThanOrEqual(to: rhs)
        #expect(isGreaterThanOrEqualResult == isGreaterThanOrEqualExpected)
    }
}

// MARK: - Positive Zero

extension Decimal128ComparableTests {
    @Test(
        "Positive zero comparison follows floating-point rules",
        arguments: [
            ("0", "0", false, true, false, true),
            ("0", "-0", false, true, false, true),
            ("0", "1", true, true, false, false)
        ] as Array<(String, String, Bool, Bool, Bool, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroComparisonFollowsFloatingPointRules(
        lhs: String,
        rhs: String,
        isLessExpected: Bool,
        isLessThanOrEqualExpected: Bool,
        isGreaterExpected: Bool,
        isGreaterThanOrEqualExpected: Bool
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let lessThanResult: Bool = lhs < rhs
        #expect(lessThanResult == isLessExpected)
        let lessThanOrEqualResult: Bool = lhs <= rhs
        #expect(lessThanOrEqualResult == isLessThanOrEqualExpected)
        let greaterThanResult: Bool = lhs > rhs
        #expect(greaterThanResult == isGreaterExpected)
        let greaterThanOrEqualResult: Bool = lhs >= rhs
        #expect(greaterThanOrEqualResult == isGreaterThanOrEqualExpected)
        let isLessResult: Bool = Self.genericIsLess(lhs, rhs)
        #expect(isLessResult == isLessExpected)
        let isLessThanOrEqualResult: Bool = lhs.isLessThanOrEqual(to: rhs)
        #expect(isLessThanOrEqualResult == isLessThanOrEqualExpected)
        let isGreaterResult: Bool = lhs.isGreater(than: rhs)
        #expect(isGreaterResult == isGreaterExpected)
        let isGreaterThanOrEqualResult: Bool = lhs.isGreaterThanOrEqual(to: rhs)
        #expect(isGreaterThanOrEqualResult == isGreaterThanOrEqualExpected)
    }
}

// MARK: - Signaling NaN

extension Decimal128ComparableTests {
    @Test("Signaling NaN is outside ordered bounds")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNIsOutsideOrderedBounds() {
        let firstResult: Bool = Decimal128.signalingNaN.isWithin(1 ... 2)
        #expect(firstResult == false)
        let secondResult: Bool = Decimal128.signalingNaN.isWithin(1, 2)
        #expect(secondResult == false)
        let isBetweenResult: Bool = Decimal128.signalingNaN.isBetween(1, 2)
        #expect(isBetweenResult == false)
    }

    @Test(
        "Signaling NaN comparison follows floating-point rules",
        arguments: [
            ("snan", "1"),
            ("1", "snan"),
            ("snan", "snan")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNComparisonFollowsFloatingPointRules(
        lhs: String,
        rhs: String
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        let lessThanResult: Bool = lhs < rhs
        #expect(lessThanResult == false)
        let greaterThanResult: Bool = lhs > rhs
        #expect(greaterThanResult == false)
        let lessThanOrEqualResult: Bool = lhs <= rhs
        #expect(lessThanOrEqualResult == false)
        let greaterThanOrEqualResult: Bool = lhs >= rhs
        #expect(greaterThanOrEqualResult == false)
        let isLessResult: Bool = Self.genericIsLess(lhs, rhs)
        #expect(isLessResult == false)
        let isLessThanOrEqualResult: Bool = lhs.isLessThanOrEqual(to: rhs)
        #expect(isLessThanOrEqualResult == false)
        let isGreaterResult: Bool = lhs.isGreater(than: rhs)
        #expect(isGreaterResult == false)
        let isGreaterThanOrEqualResult: Bool = lhs.isGreaterThanOrEqual(to: rhs)
        #expect(isGreaterThanOrEqualResult == false)
    }
}

extension Decimal128ComparableTests {
    private static func genericIsLess<Value>(
        _ lhs: Value,
        _ rhs: Value
    ) -> Bool
    where Value: Comparable {
        return lhs.isLess(than: rhs)
    }
}
