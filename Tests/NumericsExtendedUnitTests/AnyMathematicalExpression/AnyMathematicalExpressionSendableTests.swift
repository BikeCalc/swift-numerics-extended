// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import NumericsExtended
import NumericsExtendedTestSupport
import Testing

@Suite("AnyMathematicalExpression Sendable Tests")
internal struct AnyMathematicalExpressionSendableTests {
    internal init() {}

    @Test(
        "Transferring between tasks preserves the value",
        arguments: [
            .init(1),
            .init(-1),
            .init(Pi()),
            .init(Phi()),
            .init(NaN()),
            .init(Sum(1, 2)),
            .init(Difference(1, 2)),
            .init(Product(1, 2)),
            .init(Quotient(1, 2)),
            .init(Power(1, 2)),
            .init(Sum(Sum(1, 2), 3)),
            .init(Sum(1, Sum(3, 4)))
        ] as Array<AnyMathematicalExpression>
    )
    internal func transferPreservesValue(value: AnyMathematicalExpression) async {
        let result: AnyMathematicalExpression = await genericTransfer(value)
        #expect(result == value)
    }
}
