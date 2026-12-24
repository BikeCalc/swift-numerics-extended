// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Double Multipliable Tests")
internal struct DoubleMultipliableTests {
    internal init() {}

    private static let multiplicationArguments: [(Double, Double.Multiplier, Double)] = [
        (2.0, 3.0, 6.0),
        (3.0, 4.0, 12.0),
        (-2.0, 3.0, -6.0),
        (-3.0, -4.0, 12.0),
        (0.5, 1.5, 0.75),
        (1.5, 2.5, 3.75),
        (-0.5, 1.5, -0.75),
        (-1.5, -2.5, 3.75)
    ]

    private static let doublingArguments: [(Double, Double)] = [
        (2.0, 4.0),
        (3.0, 6.0),
        (-2.0, -4.0),
        (-3.0, -6.0),
        (0.5, 1.0),
        (1.5, 3.0),
        (-0.5, -1.0),
        (-1.5, -3.0)
    ]

    @Test(
        "Is multiple of",
        arguments: [
            (6.0, 3.0, true),
            (7.0, 3.0, false),
            (-6.0, 3.0, true),
            (-7.0, 3.0, false),
            (1.5, 0.5, true),
            (1.5, 2.5, false),
            (-1.5, 0.5, true),
            (-1.5, 2.5, false)
        ] as Array<(Double, Double, Bool)>
    )
    internal func isMultipleOf(
        multiplicand: Double,
        multiplier: Double,
        expected: Bool
    ) {
        let result: Bool = multiplicand.isMultiple(of: multiplier)
        #expect(result == expected)
    }

    @Test(
        "Multiplication succeeds",
        arguments: Self.multiplicationArguments
    )
    internal func multiplicationSucceeds(
        multiplicand: Double,
        multiplier: Double.Multiplier,
        product: Double
    ) {
        let result: Double = multiplicand * multiplier
        #expect(result == product)
    }

    @Test(
        "Multiplication equal succeeds",
        arguments: Self.multiplicationArguments
    )
    internal func multiplicationEqualSucceeds(
        multiplicand: Double,
        multiplier: Double.Multiplier,
        product: Double
    ) {
        var result: Double = multiplicand
        result *= multiplier
        #expect(result == product)
    }

    @Test(
        "Multiplying by succeeds",
        arguments: Self.multiplicationArguments
    )
    internal func multiplyingBySucceeds(
        multiplicand: Double,
        multiplier: Double.Multiplier,
        product: Double
    ) throws {
        let result: Double = try multiplicand.multiplying(by: multiplier)
        #expect(result == product)
    }

    @Test(
        "Multiply by succeeds",
        arguments: Self.multiplicationArguments
    )
    internal func multiplyBySucceeds(
        multiplicand: Double,
        multiplier: Double.Multiplier,
        product: Double
    ) throws {
        var result: Double = multiplicand
        try result.multiply(by: multiplier)
        #expect(result == product)
    }

    @Test(
        "Doubled succeeds",
        arguments: Self.doublingArguments
    )
    internal func doubledSucceeds(
        multiplicand: Double,
        product: Double
    ) {
        let result: Double = multiplicand.doubled()
        #expect(result == product)
    }

    @Test(
        "Double succeeds",
        arguments: Self.doublingArguments
    )
    internal func doubleSucceeds(
        multiplicand: Double,
        product: Double
    ) {
        var result: Double = multiplicand
        result.double()
        #expect(result == product)
    }
}

extension DoubleMultipliableTests {
    @Test(
        "Multiplication is commutative",
        arguments: Self.multiplicationArguments
    )
    internal func multiplicationIsCommutative(
        multiplicand: Double,
        multiplier: Double.Multiplier,
        product _: Double
    ) {
        let result: Double = multiplicand * multiplier
        #expect(result == multiplier * multiplicand)
    }
}

// MARK: - NaN

extension DoubleMultipliableTests {
    @Test(
        "NaN multiple predicate follows floating-point rules",
        arguments: [
            .zero,
            .negativeZero,
            2.0,
            .infinity,
            .negativeInfinity
        ] as Array<Double>
    )
    internal func nanMultiplePredicateFollowsFloatingPointRules(other: Double) {
        let firstResult: Bool = Double.nan.isMultiple(of: other)
        #expect(firstResult == false)
        let secondResult: Bool = other.isMultiple(of: .nan)
        #expect(secondResult == false)
    }

    @Test(
        "Multiplying positive zero by infinity returns NaN",
        arguments: [
            (.zero, .infinity),
            (.zero, .negativeInfinity),
            (.infinity, .zero),
            (.negativeInfinity, .zero)
        ] as Array<(Double, Double.Multiplier)>
    )
    internal func multiplyingPositiveZeroByInfinityReturnsNaN(
        multiplicand: Double,
        multiplier: Double.Multiplier
    ) {
        let result: Double = multiplicand * multiplier
        #expect(result.isNaN == true)
    }

    @Test(
        "Multiplying negative zero by infinity returns NaN",
        arguments: [
            (.negativeZero, .infinity),
            (.negativeZero, .negativeInfinity),
            (.infinity, .negativeZero),
            (.negativeInfinity, .negativeZero)
        ] as Array<(Double, Double.Multiplier)>
    )
    internal func multiplyingNegativeZeroByInfinityReturnsNaN(
        multiplicand: Double,
        multiplier: Double.Multiplier
    ) {
        let result: Double = multiplicand * multiplier
        #expect(result.isNaN == true)
    }

    @Test(
        "Multiplying NaN returns NaN",
        arguments: [
            .nan,
            .zero,
            .negativeZero,
            1.0,
            -1.0,
            .infinity,
            .negativeInfinity
        ] as Array<Double.Multiplier>
    )
    internal func multiplyingNaNReturnsNaN(multiplier: Double.Multiplier) {
        let result: Double = Double.nan * multiplier
        #expect(result.isNaN == true)
    }

    @Test(
        "Multiplying by NaN returns NaN",
        arguments: [
            .zero,
            .negativeZero,
            1.0,
            -1.0,
            .infinity,
            .negativeInfinity
        ] as Array<Double>
    )
    internal func multiplyingByNaNReturnsNaN(multiplicand: Double) {
        let result: Double = multiplicand * Double.nan
        #expect(result.isNaN == true)
    }
}

// MARK: - Negative Infinity

extension DoubleMultipliableTests {
    @Test(
        "Negative infinity multiple predicate follows floating-point rules",
        arguments: [
            .zero,
            .negativeZero,
            2.0,
            .infinity,
            .negativeInfinity
        ] as Array<Double>
    )
    internal func negativeInfinityMultiplePredicateFollowsFloatingPointRules(other: Double) {
        let result: Bool = Double.negativeInfinity.isMultiple(of: other)
        #expect(result == false)
    }

    @Test(
        "Multiplying negative infinity follows floating-point rules",
        arguments: [
            (.infinity, .negativeInfinity),
            (.negativeInfinity, .infinity),
            (1.0, .negativeInfinity),
            (-1.0, .infinity)
        ] as Array<(Double.Multiplier, Double)>
    )
    internal func multiplyingNegativeInfinityFollowsFloatingPointRules(
        multiplier: Double.Multiplier,
        product: Double
    ) {
        let result: Double = Double.negativeInfinity * multiplier
        #expect(result == product)
    }
}

// MARK: - Negative One

extension DoubleMultipliableTests {
    @Test(
        "Multiplying by negative one returns opposite value",
        arguments: [
            (2.0, -2.0),
            (3.0, -3.0),
            (-2.0, 2.0),
            (-3.0, 3.0),
            (0.5, -0.5),
            (1.5, -1.5),
            (-0.5, 0.5),
            (-1.5, 1.5)
        ] as Array<(Double, Double)>
    )
    internal func multiplyingByNegativeOneReturnsOppositeValue(
        multiplicand: Double,
        product: Double
    ) {
        let result: Double = multiplicand * -1.0
        #expect(result == product)
    }
}

// MARK: - Negative Zero

extension DoubleMultipliableTests {
    @Test(
        "Is multiple of negative zero returns false",
        arguments: [
            2.0,
            3.0,
            -2.0,
            -3.0,
            0.5,
            1.5,
            -0.5,
            -1.5
        ] as Array<Double>
    )
    internal func isMultipleOfNegativeZeroReturnsFalse(multiplicand: Double) {
        let result: Bool = multiplicand.isMultiple(of: Double.negativeZero)
        #expect(result == false)
    }

    @Test(
        "Negative zero multiple predicate follows floating-point rules",
        arguments: [
            (.zero, true),
            (.negativeZero, true),
            (2.0, true),
            (.infinity, true),
            (.negativeInfinity, true)
        ] as Array<(Double, Bool)>
    )
    internal func negativeZeroMultiplePredicateFollowsFloatingPointRules(
        other: Double,
        expected: Bool
    ) {
        let result: Bool = Double.negativeZero.isMultiple(of: other)
        #expect(result == expected)
    }

    @Test(
        "Multiplying negative zero follows floating-point rules",
        arguments: [
            (.zero, .negativeZero),
            (.negativeZero, .zero),
            (1.0, .negativeZero),
            (-1.0, .zero)
        ] as Array<(Double.Multiplier, Double)>
    )
    internal func multiplyingNegativeZeroFollowsFloatingPointRules(
        multiplier: Double.Multiplier,
        product: Double
    ) {
        let result: Double = Double.negativeZero * multiplier
        #expect(result == product)
        #expect(result.sign == product.sign)
    }
}

// MARK: - Positive Infinity

extension DoubleMultipliableTests {
    @Test(
        "Positive infinity multiple predicate follows floating-point rules",
        arguments: [
            .zero,
            .negativeZero,
            2.0,
            .infinity,
            .negativeInfinity
        ] as Array<Double>
    )
    internal func positiveInfinityMultiplePredicateFollowsFloatingPointRules(other: Double) {
        let result: Bool = Double.infinity.isMultiple(of: other)
        #expect(result == false)
    }

    @Test(
        "Multiplying positive infinity follows floating-point rules",
        arguments: [
            (.infinity, .infinity),
            (.negativeInfinity, .negativeInfinity),
            (1.0, .infinity),
            (-1.0, .negativeInfinity)
        ] as Array<(Double.Multiplier, Double)>
    )
    internal func multiplyingPositiveInfinityFollowsFloatingPointRules(
        multiplier: Double.Multiplier,
        product: Double
    ) {
        let result: Double = Double.infinity * multiplier
        #expect(result == product)
    }
}

// MARK: - Positive One

extension DoubleMultipliableTests {
    @Test(
        "Multiplying by positive one preserves multiplicand",
        arguments: [
            2.0,
            3.0,
            -2.0,
            -3.0,
            0.5,
            1.5,
            -0.5,
            -1.5
        ] as Array<Double>
    )
    internal func multiplyingByPositiveOnePreservesMultiplicand(multiplicand: Double) {
        let result: Double = multiplicand * 1.0
        #expect(result == multiplicand)
    }
}

// MARK: - Positive Zero

extension DoubleMultipliableTests {
    @Test(
        "Is multiple of positive zero returns false",
        arguments: [
            2.0,
            3.0,
            -2.0,
            -3.0,
            0.5,
            1.5,
            -0.5,
            -1.5
        ] as Array<Double>
    )
    internal func isMultipleOfPositiveZeroReturnsFalse(multiplicand: Double) {
        let result: Bool = multiplicand.isMultiple(of: Double.zero)
        #expect(result == false)
    }

    @Test(
        "Multiplying by positive zero returns positive or negative zero",
        arguments: [
            2.0,
            3.0,
            -2.0,
            -3.0,
            0.5,
            1.5,
            -0.5,
            -1.5
        ] as Array<Double>
    )
    internal func multiplyingByPositiveZeroReturnsPositiveOrNegativeZero(multiplicand: Double) {
        let result: Double = multiplicand * Double.zero
        #expect(result == Double.zero)
    }

    @Test(
        "Positive zero multiple predicate follows floating-point rules",
        arguments: [
            (.zero, true),
            (.negativeZero, true),
            (2.0, true),
            (.infinity, true),
            (.negativeInfinity, true)
        ] as Array<(Double, Bool)>
    )
    internal func positiveZeroMultiplePredicateFollowsFloatingPointRules(
        other: Double,
        expected: Bool
    ) {
        let result: Bool = Double.zero.isMultiple(of: other)
        #expect(result == expected)
    }

    @Test(
        "Multiplying positive zero follows floating-point rules",
        arguments: [
            (.zero, .zero),
            (.negativeZero, .negativeZero),
            (1.0, .zero),
            (-1.0, .negativeZero)
        ] as Array<(Double.Multiplier, Double)>
    )
    internal func multiplyingPositiveZeroFollowsFloatingPointRules(
        multiplier: Double.Multiplier,
        product: Double
    ) {
        let result: Double = Double.zero * multiplier
        #expect(result == product)
        #expect(result.sign == product.sign)
    }
}

// MARK: - Signaling NaN

extension DoubleMultipliableTests {
    @Test(
        "Signaling NaN multiple predicate follows floating-point rules",
        arguments: [
            .zero,
            .negativeZero,
            2.0,
            .infinity,
            .negativeInfinity
        ] as Array<Double>
    )
    internal func signalingNaNMultiplePredicateFollowsFloatingPointRules(other: Double) {
        let firstResult: Bool = Double.signalingNaN.isMultiple(of: other)
        #expect(firstResult == false)
        let secondResult: Bool = other.isMultiple(of: .signalingNaN)
        #expect(secondResult == false)
    }

    @Test(
        "Multiplying signaling NaN returns NaN",
        arguments: [
            .signalingNaN,
            .zero,
            .negativeZero,
            1.0,
            -1.0,
            .infinity,
            .negativeInfinity
        ] as Array<Double.Multiplier>
    )
    internal func multiplyingSignalingNaNReturnsNaN(multiplier: Double.Multiplier) {
        let result: Double = Double.signalingNaN * multiplier
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }

    @Test(
        "Multiplying by signaling NaN returns NaN",
        arguments: [
            .zero,
            .negativeZero,
            1.0,
            -1.0,
            .infinity,
            .negativeInfinity
        ] as Array<Double>
    )
    internal func multiplyingBySignalingNaNReturnsNaN(multiplicand: Double) {
        let result: Double = multiplicand * Double.signalingNaN
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }
}
