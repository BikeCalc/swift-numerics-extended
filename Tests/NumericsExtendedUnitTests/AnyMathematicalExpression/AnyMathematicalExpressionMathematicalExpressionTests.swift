// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("AnyMathematicalExpression MathematicalExpression Tests")
internal struct AnyMathematicalExpressionMathematicalExpressionTests {
    internal init() {}

    private static let evaluationArguments: Array<(AnyMathematicalExpression, Double, String)> = [
        (.init(1), 1.0, "1"),
        (.init(-1), -1.0, "-1"),
        (.init(Pi()), .pi, "3.141592653589793238462643383279503"),
        (.init(Phi()), 1.618033988749895, "1.618033988749894848204586834365638"),
        (.init(NaN()), .nan, "nan"),
        (.init(Sum(1, 2)), 3.0, "3"),
        (.init(Difference(1, 2)), -1.0, "-1"),
        (.init(Product(1, 2)), 2.0, "2"),
        (.init(Quotient(1, 2)), 0.5, "0.5"),
        (.init(Power(1, 2)), 1.0, "1"),
        (.init(Sum(Sum(1, 2), 3)), 6.0, "6"),
        (.init(Sum(1, Sum(3, 4))), 8.0, "8")
    ]

    @Test(
        "Evaluation as Double succeeds",
        arguments: Self.evaluationArguments.map { ($0.0, $0.1) }
    )
    internal func evaluationAsDoubleSucceeds(
        value: AnyMathematicalExpression,
        expected: Double
    ) {
        let result: Double = value.evaluated(as: Double.self)
        if expected.isNaN {
            #expect(result.isNaN)
        } else {
            #expect(result == expected)
        }
    }

    @Test(
        "Evaluation as Decimal128 succeeds",
        arguments: Self.evaluationArguments.map { ($0.0, $0.2) }
    )
    @available(anyAppleOS 26.0, *)
    internal func evaluationAsDecimal128Succeeds(
        value: AnyMathematicalExpression,
        expected: String
    ) throws {
        let result: Decimal128 = value.evaluated(as: Decimal128.self)
        let expected: Decimal128 = try #require(Decimal128(expected))
        if expected.isNaN {
            #expect(result.isNaN)
        } else {
            #expect(result == expected)
        }
    }

    @Test("Precedence group")
    internal func precedenceGroup() {
        let result: PrecedenceGroup = AnyMathematicalExpression.precedenceGroup
        let expected: PrecedenceGroup = .init(precedence: .max, associativity: .none)
        #expect(result == expected)
    }
}

extension AnyMathematicalExpressionMathematicalExpressionTests {
    @Test("Evaluation uses the precision of the selected floating-point type")
    @available(anyAppleOS 26.0, *)
    internal func evaluationPreservesPrecision() {
        let value: AnyMathematicalExpression = .init(Difference(9_007_199_254_740_993, 9_007_199_254_740_992))
        #expect(value.evaluated(as: Double.self) == 0)
        #expect(value.evaluated(as: Decimal128.self) == Decimal128(1))
    }

    @Test("Evaluation uses the range of the selected floating-point type")
    @available(anyAppleOS 26.0, *)
    internal func evaluationPreservesRange() throws {
        let value: AnyMathematicalExpression = .init(Power(10, 400))
        #expect(value.evaluated(as: Double.self) == .infinity)
        #expect(value.evaluated(as: Decimal128.self) == (try #require(Decimal128("1e400"))))
    }
}
