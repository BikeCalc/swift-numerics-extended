// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("AnyMathematicalExpression CustomStringConvertible Tests")
internal struct AnyMathematicalExpressionCustomStringConvertibleTests {
    internal init() {}

    @Test(
        "Description succeeds",
        arguments: [
            (.init(1), "1"),
            (.init(-1), "-1"),
            (.init(Pi()), "π"),
            (.init(Phi()), "φ"),
            (.init(NaN()), "NaN"),
            (.init(Sum(1, 2)), "1 + 2"),
            (.init(Difference(1, 2)), "1 - 2"),
            (.init(Product(1, 2)), "1 * 2"),
            (.init(Quotient(1, 2)), "1 / 2"),
            (.init(Power(1, 2)), "1^2"),
            (.init(Sum(Sum(1, 2), 3)), "1 + 2 + 3"),
            (.init(Sum(1, Sum(3, 4))), "1 + (3 + 4)")
        ] as Array<(AnyMathematicalExpression, String)>
    )
    internal func descriptionSucceeds(
        value: AnyMathematicalExpression,
        expected: String
    ) {
        #expect(value.description == expected)
    }
}

// MARK: - Any

extension AnyMathematicalExpressionCustomStringConvertibleTests {
    @Test("Repeated type erasure preserves the description")
    internal func repeatedTypeErasurePreservesDescription() {
        let value: AnyMathematicalExpression = .init(AnyMathematicalExpression(Sum(1, 2)))
        #expect(value.description == "1 + 2")
    }
}
