// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Phi MathematicalExpression Tests")
internal struct PhiMathematicalExpressionTests {
    internal init() {}

    @Test("Evaluation as Double returns the golden ratio")
    internal func evaluationAsDoubleReturnsPhi() {
        let result: Double = Phi().evaluated(as: Double.self)
        #expect(result == 1.618033988749895)
    }

    @Test("Evaluation as Decimal128 returns the golden ratio")
    @available(anyAppleOS 26.0, *)
    internal func evaluationAsDecimal128ReturnsPhi() throws {
        let result: Decimal128 = Phi().evaluated(as: Decimal128.self)
        let expected: Decimal128 = try #require(Decimal128("1.618033988749894848204586834365638"))
        #expect(result == expected)
    }

    @Test("Precedence group")
    internal func precedenceGroup() {
        let result: PrecedenceGroup = Phi.precedenceGroup
        let expected: PrecedenceGroup = .init(precedence: .max, associativity: .none)
        #expect(result == expected)
    }
}
