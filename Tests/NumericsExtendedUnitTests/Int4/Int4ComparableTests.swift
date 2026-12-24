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

@Suite("Int4 Comparable Tests")
internal struct Int4ComparableTests {
    internal init() {}

    private static let comparisonArguments: Array<ComparisonArgument<Int4>> = [
        (1, 1, false, true, false, true),
        (-1, -1, false, true, false, true),
        (2, 3, true, true, false, false),
        (3, 2, false, false, true, true),
        (-2, 3, true, true, false, false),
        (-3, -2, true, true, false, false)
    ]

    private static let rangeArguments: Array<(Int4, Int4, Int4)> = [
        (1, 2, 4),
        (2, 2, 4),
        (3, 2, 4),
        (4, 2, 4),
        (5, 2, 4),
        (-5, -4, -2),
        (-4, -4, -2),
        (-3, -4, -2),
        (-2, -4, -2),
        (-1, -4, -2)
    ]

    @Test(
        "Is less than",
        arguments: Self.comparisonArguments.map { ($0.lhs, $0.rhs, $0.isLess) }
    )
    internal func isLessThan(
        lhs: Int4,
        rhs: Int4,
        isLessExpected: Bool
    ) {
        let lessThanResult: Bool = lhs < rhs
        #expect(lessThanResult == isLessExpected)
        let isLessResult: Bool = lhs.isLess(than: rhs)
        #expect(isLessResult == isLessExpected)
    }

    @Test(
        "Is less than or equal",
        arguments: Self.comparisonArguments.map { ($0.lhs, $0.rhs, $0.isLessThanOrEqual) }
    )
    internal func isLessThanOrEqualTo(
        lhs: Int4,
        rhs: Int4,
        isLessThanOrEqualExpected: Bool
    ) {
        let lessThanOrEqualResult: Bool = lhs <= rhs
        #expect(lessThanOrEqualResult == isLessThanOrEqualExpected)
        let isLessThanOrEqualResult: Bool = lhs.isLessThanOrEqual(to: rhs)
        #expect(isLessThanOrEqualResult == isLessThanOrEqualExpected)
    }

    @Test(
        "Is greater than",
        arguments: Self.comparisonArguments.map { ($0.lhs, $0.rhs, $0.isGreater) }
    )
    internal func isGreaterThan(
        lhs: Int4,
        rhs: Int4,
        isGreaterExpected: Bool
    ) {
        let greaterThanResult: Bool = lhs > rhs
        #expect(greaterThanResult == isGreaterExpected)
        let isGreaterResult: Bool = lhs.isGreater(than: rhs)
        #expect(isGreaterResult == isGreaterExpected)
    }

    @Test(
        "Is greater than or equal",
        arguments: Self.comparisonArguments.map { ($0.lhs, $0.rhs, $0.isGreaterThanOrEqual) }
    )
    internal func isGreaterThanOrEqualTo(
        lhs: Int4,
        rhs: Int4,
        isGreaterThanOrEqualExpected: Bool
    ) {
        let greaterThanOrEqualResult: Bool = lhs >= rhs
        #expect(greaterThanOrEqualResult == isGreaterThanOrEqualExpected)
        let isGreaterThanOrEqualResult: Bool = lhs.isGreaterThanOrEqual(to: rhs)
        #expect(isGreaterThanOrEqualResult == isGreaterThanOrEqualExpected)
    }

    @Test(
        "Is within closed range",
        arguments: Self.rangeArguments
    )
    internal func isWithinClosedRange(
        value: Int4,
        lowerBound: Int4,
        upperBound: Int4
    ) {
        let range: ClosedRange<Int4> = lowerBound ... upperBound
        let result: Bool = value.isWithin(range)
        #expect(result == range.contains(value))
    }

    @Test(
        "Is within bounds",
        arguments: Self.rangeArguments
    )
    internal func isWithinBounds(
        value: Int4,
        lowerBound: Int4,
        upperBound: Int4
    ) {
        let result: Bool = value.isWithin(lowerBound, upperBound) == true
        #expect(result == (value >= lowerBound && value <= upperBound))
    }

    @Test(
        "Is between bounds",
        arguments: Self.rangeArguments
    )
    internal func isBetweenBounds(
        value: Int4,
        lowerBound: Int4,
        upperBound: Int4
    ) {
        let result: Bool = value.isBetween(lowerBound, upperBound) == true
        #expect(result == (value > lowerBound && value < upperBound))
    }
}
