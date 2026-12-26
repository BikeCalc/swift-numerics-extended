// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Product CustomDebugStringConvertible Tests")
internal struct ProductCustomDebugStringConvertibleTests {
    internal init() {}

    @Test(
        "Debug description succeeds",
        arguments: [
            (Product(1, 2), "Product<Int, Int>(1, 2)"),
            (Product(-1, 2), "Product<Int, Int>(-1, 2)"),
            (Product(1, -2), "Product<Int, Int>(1, -2)"),
            (Product(-1, -2), "Product<Int, Int>(-1, -2)"),
            (Product(Product(1, 2), 3), "Product<Product<Int, Int>, Int>(Product<Int, Int>(1, 2), 3)"),
            (Product(1, Product(3, 4)), "Product<Int, Product<Int, Int>>(1, Product<Int, Int>(3, 4))")
        ] as Array<(any CustomDebugStringConvertible & MathematicalExpression & Sendable, String)>
    )
    internal func debugDescriptionSucceeds(
        value: any CustomDebugStringConvertible & MathematicalExpression & Sendable,
        debugDescription: String
    ) {
        #expect(value.debugDescription == debugDescription)
    }
}
