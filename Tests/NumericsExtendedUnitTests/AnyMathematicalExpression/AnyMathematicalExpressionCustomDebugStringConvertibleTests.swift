// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("AnyMathematicalExpression CustomDebugStringConvertible Tests")
internal struct AnyMathematicalExpressionCustomDebugStringConvertibleTests {
    internal init() {}

    @Test(
        "Debug description succeeds",
        arguments: [
            (.init(1), "AnyMathematicalExpression(1)"),
            (.init(-1), "AnyMathematicalExpression(-1)"),
            (.init(Pi()), "AnyMathematicalExpression(Pi())"),
            (.init(Phi()), "AnyMathematicalExpression(Phi())"),
            (.init(NaN()), "AnyMathematicalExpression(NaN())"),
            (.init(Sum(1, 2)), "AnyMathematicalExpression(Sum<Int, Int>(1, 2))"),
            (.init(Difference(1, 2)), "AnyMathematicalExpression(Difference<Int, Int>(1, 2))"),
            (.init(Product(1, 2)), "AnyMathematicalExpression(Product<Int, Int>(1, 2))"),
            (.init(Quotient(1, 2)), "AnyMathematicalExpression(Quotient<Int, Int>(1, 2))"),
            (.init(Power(1, 2)), "AnyMathematicalExpression(Power<Int, Int>(1, 2))"),
            (.init(Sum(Sum(1, 2), 3)), "AnyMathematicalExpression(Sum<Sum<Int, Int>, Int>(Sum<Int, Int>(1, 2), 3))"),
            (.init(Sum(1, Sum(3, 4))), "AnyMathematicalExpression(Sum<Int, Sum<Int, Int>>(1, Sum<Int, Int>(3, 4)))")
        ] as Array<(AnyMathematicalExpression, String)>
    )
    internal func debugDescriptionSucceeds(
        value: AnyMathematicalExpression,
        debugDescription: String
    ) {
        #expect(value.debugDescription == debugDescription)
    }
}

// MARK: - Any

extension AnyMathematicalExpressionCustomDebugStringConvertibleTests {
    @Test("Repeated type erasure preserves the description")
    internal func repeatedTypeErasurePreservesDescription() {
        let value: AnyMathematicalExpression = .init(AnyMathematicalExpression(Sum(1, 2)))
        #expect(value.debugDescription == "AnyMathematicalExpression(Sum<Int, Int>(1, 2))")
    }
}
