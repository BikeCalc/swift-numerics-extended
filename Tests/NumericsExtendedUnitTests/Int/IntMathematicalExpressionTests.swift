// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Int MathematicalExpression Tests")
internal struct IntMathematicalExpressionTests {
    internal init() {}

    private static let evaluationArguments: Array<(Int, String)> = [
        (1, "1"),
        (-1, "-1"),
        (2, "2"),
        (-2, "-2")
    ]

    @Test(
        "Evaluation as Double succeeds",
        arguments: Self.evaluationArguments
    )
    internal func evaluationAsDoubleSucceeds(
        value: Int,
        expected: String
    ) throws {
        let result: Double = value.evaluated(as: Double.self)
        let expected: Double = try #require(Double(expected))
        #expect(result == expected)
    }

    @Test(
        "Evaluation as Decimal128 succeeds",
        arguments: Self.evaluationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func evaluationAsDecimal128Succeeds(
        value: Int,
        expected: String
    ) throws {
        let result: Decimal128 = value.evaluated(as: Decimal128.self)
        let expected: Decimal128 = try #require(Decimal128(expected))
        #expect(result == expected)
    }

    @Test("Precedence group")
    internal func precedenceGroup() {
        let result: PrecedenceGroup = Int.precedenceGroup
        let expected: PrecedenceGroup = .init(precedence: .max, associativity: .none)
        #expect(result == expected)
    }
}
