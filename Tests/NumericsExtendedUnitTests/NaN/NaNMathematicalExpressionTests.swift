// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("NaN MathematicalExpression Tests")
internal struct NaNMathematicalExpressionTests {
    internal init() {}

    @Test("Evaluation as Double returns NaN")
    internal func evaluationAsDoubleReturnsNaN() {
        let result: Double = NaN().evaluated(as: Double.self)
        #expect(result.isNaN == true)
    }

    @Test("Evaluation as Decimal128 returns NaN")
    @available(anyAppleOS 26.0, *)
    internal func evaluationAsDecimal128ReturnsNaN() {
        let result: Decimal128 = NaN().evaluated(as: Decimal128.self)
        #expect(result.isNaN == true)
    }

    @Test("Precedence group")
    internal func precedenceGroup() {
        let result: PrecedenceGroup = NaN.precedenceGroup
        let expected: PrecedenceGroup = .init(precedence: .max, associativity: .none)
        #expect(result == expected)
    }
}
