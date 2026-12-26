// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Product CustomStringConvertible Tests")
internal struct ProductCustomStringConvertibleTests {
    internal init() {}

    @Test(
        "Description succeeds",
        arguments: [
            (Product(1, 2), "1 * 2"),
            (Product(-1, 2), "(-1) * 2"),
            (Product(1, -2), "1 * (-2)"),
            (Product(-1, -2), "(-1) * (-2)"),
            (Product(Product(1, 2), 3), "(1 * 2) * 3"),
            (Product(1, Product(3, 4)), "1 * (3 * 4)")
        ] as Array<(any CustomStringConvertible & MathematicalExpression & Sendable, String)>
    )
    internal func descriptionSucceeds(
        value: any CustomStringConvertible & MathematicalExpression & Sendable,
        expected: String
    ) {
        #expect(value.description == expected)
    }
}
