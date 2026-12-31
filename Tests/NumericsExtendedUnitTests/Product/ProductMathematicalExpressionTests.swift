// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Product MathematicalExpression Tests")
internal struct ProductMathematicalExpressionTests {
    internal init() {}

    private static let evaluationArguments: Array<(any MathematicalExpression & Sendable, Double, String)> = [
        (Product(1, 2), 2.0, "2"),
        (Product(-1, 2), -2.0, "-2"),
        (Product(1, -2), -2.0, "-2"),
        (Product(-1, -2), 2.0, "2"),
        (Product(Product(1, 2), 3), 6.0, "6"),
        (Product(1, Product(3, 4)), 12.0, "12")
    ]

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

    @Test("Precedence group")
    internal func precedenceGroup() {
        let result: PrecedenceGroup = Product<Int, Int>.precedenceGroup
        let expected: PrecedenceGroup = .init(precedence: 20, associativity: .left)
        #expect(result == expected)
    }
}
