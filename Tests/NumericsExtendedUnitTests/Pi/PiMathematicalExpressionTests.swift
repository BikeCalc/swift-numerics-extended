// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Pi MathematicalExpression Tests")
internal struct PiMathematicalExpressionTests {
    internal init() {}

    @Test("Evaluation as Double returns pi")
    internal func evaluationAsDoubleReturnsPi() {
        let result: Double = Pi().evaluated(as: Double.self)
        #expect(result == Double.pi)
    }

    @Test("Evaluation as Decimal128 returns pi")
    @available(anyAppleOS 26.0, *)
    internal func evaluationAsDecimal128ReturnsPi() {
        let result: Decimal128 = Pi().evaluated(as: Decimal128.self)
        #expect(result == Decimal128.pi)
    }

    @Test("Precedence group")
    internal func precedenceGroup() {
        let result: PrecedenceGroup = Pi.precedenceGroup
        let expected: PrecedenceGroup = .init(precedence: .max, associativity: .none)
        #expect(result == expected)
    }
}
