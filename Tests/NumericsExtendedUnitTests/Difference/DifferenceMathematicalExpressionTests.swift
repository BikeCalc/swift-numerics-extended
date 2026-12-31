// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Difference MathematicalExpression Tests")
internal struct DifferenceMathematicalExpressionTests {
    internal init() {}

    private static let evaluationArguments: Array<(any MathematicalExpression & Sendable, Double, String)> = [
        (Difference(1, 2), -1.0, "-1"),
        (Difference(-1, 2), -3.0, "-3"),
        (Difference(1, -2), 3.0, "3"),
        (Difference(-1, -2), 1.0, "1"),
        (Difference(Difference(1, 2), 3), -4.0, "-4"),
        (Difference(1, Difference(3, 4)), 2.0, "2")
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
        let result: PrecedenceGroup = Difference<Int, Int>.precedenceGroup
        let expected: PrecedenceGroup = .init(precedence: 10, associativity: .left)
        #expect(result == expected)
    }
}
