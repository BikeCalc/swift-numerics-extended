// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Power MathematicalExpression Tests")
internal struct PowerMathematicalExpressionTests {
    internal init() {}

    private static let evaluationArguments: Array<(any MathematicalExpression & Sendable, Double, String)> = [
        (Power(2, 3), 8.0, "8"),
        (Power(-2, 3), -8.0, "-8"),
        (Power(2, -3), 0.125, "0.125"),
        (Power(-2, -3), -0.125, "-0.125"),
        (Power(2, 0), 1.0, "1"),
        (Power(Power(2, 3), 4), 4096.0, "4096")
    ]

    @Test("Precedence group")
    internal func precedenceGroup() {
        let result: PrecedenceGroup = Power<Int, Int>.precedenceGroup
        let expected: PrecedenceGroup = .init(precedence: 30, associativity: .right)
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

// MARK: - Int128Min

extension PowerMathematicalExpressionTests {
    @Test("Evaluation handles the minimum signed exponent")
    @available(iOS 18.0, macCatalyst 18.0, macOS 15.0, tvOS 18.0, visionOS 2.0, watchOS 11.0, *)
    internal func evaluationHandlesTheMinimumSignedExponent() {
        let result: Double = Power(2, Int128.min).evaluated(as: Double.self)
        #expect(result == .zero)
    }
}

// MARK: - UInt64Max

extension PowerMathematicalExpressionTests {
    @Test("Evaluation preserves the parity of a wide unsigned exponent")
    internal func evaluationPreservesTheParityOfAWideUnsignedExponent() {
        let result: Double = Power(-1, UInt64.max).evaluated(as: Double.self)
        #expect(result == -1.0)
    }
}
