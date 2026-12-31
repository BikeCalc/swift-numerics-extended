// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Quotient MathematicalExpression Tests")
internal struct QuotientMathematicalExpressionTests {
    internal init() {}

    private static let evaluationArguments: Array<(any MathematicalExpression & Sendable, Double, String)> = [
        (Quotient(1, 2), 0.5, "0.5"),
        (Quotient(-1, 2), -0.5, "-0.5"),
        (Quotient(1, -2), -0.5, "-0.5"),
        (Quotient(-1, -2), 0.5, "0.5"),
        (Quotient(Quotient(1, 2), 4), 0.125, "0.125"),
        (Quotient(1, Quotient(2, 4)), 2.0, "2")
    ]

    @Test("Precedence group")
    internal func precedenceGroup() {
        let result: PrecedenceGroup = Quotient<Int, Int>.precedenceGroup
        let expected: PrecedenceGroup = .init(precedence: 20, associativity: .left)
        #expect(result == expected)
    }

    @Test(
        "Evaluation as Double succeeds",
        arguments: Self.evaluationArguments.map { ($0.0, $0.1) }
    )
    internal func evaluationAsDoubleSucceeds(
        value: any MathematicalExpression & Sendable,
        expected: Double
    ) {
        let result: Double = value.evaluated(as: Double.self)
        #expect(result == expected)
    }

    @Test(
        "Evaluation as Decimal128 succeeds",
        arguments: Self.evaluationArguments.map { ($0.0, $0.2) }
    )
    @available(anyAppleOS 26.0, *)
    internal func evaluationAsDecimal128Succeeds(
        value: any MathematicalExpression & Sendable,
        expected: String
    ) throws {
        let result: Decimal128 = value.evaluated(as: Decimal128.self)
        let expected: Decimal128 = try #require(Decimal128(expected))
        #expect(result == expected)
    }
}

// MARK: - NaN

extension QuotientMathematicalExpressionTests {
    @Test("Evaluation as Double returns NaN")
    internal func zeroDividedByZeroReturnsNaNAsDouble() {
        let result: Double = Quotient(0, 0).evaluated(as: Double.self)
        #expect(result.isNaN)
    }

    @Test("Evaluation as Decimal128 returns NaN")
    @available(anyAppleOS 26.0, *)
    internal func zeroDividedByZeroReturnsNaNAsDecimal128() {
        let result: Decimal128 = Quotient(0, 0).evaluated(as: Decimal128.self)
        #expect(result.isNaN)
    }
}

// MARK: - Negative Infinity

extension QuotientMathematicalExpressionTests {
    @Test("Evaluation as Double returns negative infinity")
    internal func negativeDividendDividedByZeroReturnsNegativeInfinityAsDouble() {
        let result: Double = Quotient(-1, 0).evaluated(as: Double.self)
        #expect(result == .negativeInfinity)
    }

    @Test("Evaluation as Decimal128 returns negative infinity")
    @available(anyAppleOS 26.0, *)
    internal func negativeDividendDividedByZeroReturnsNegativeInfinityAsDecimal128() {
        let result: Decimal128 = Quotient(-1, 0).evaluated(as: Decimal128.self)
        #expect(result == .negativeInfinity)
    }
}

// MARK: - Positive Infinity

extension QuotientMathematicalExpressionTests {
    @Test("Evaluation as Double returns positive infinity")
    internal func positiveDividendDividedByZeroReturnsPositiveInfinityAsDouble() {
        let result: Double = Quotient(1, 0).evaluated(as: Double.self)
        #expect(result == .infinity)
    }

    @Test("Evaluation as Decimal128 returns positive infinity")
    @available(anyAppleOS 26.0, *)
    internal func positiveDividendDividedByZeroReturnsPositiveInfinityAsDecimal128() {
        let result: Decimal128 = Quotient(1, 0).evaluated(as: Decimal128.self)
        #expect(result == .infinity)
    }
}
