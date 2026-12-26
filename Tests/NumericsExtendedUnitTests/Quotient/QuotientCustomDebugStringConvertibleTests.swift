// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Quotient CustomDebugStringConvertible Tests")
internal struct QuotientCustomDebugStringConvertibleTests {
    internal init() {}

    @Test(
        "Debug description succeeds",
        arguments: [
            (Quotient(1, 2), "Quotient<Int, Int>(1, 2)"),
            (Quotient(-1, 2), "Quotient<Int, Int>(-1, 2)"),
            (Quotient(1, -2), "Quotient<Int, Int>(1, -2)"),
            (Quotient(-1, -2), "Quotient<Int, Int>(-1, -2)"),
            (Quotient(Quotient(1, 2), 3), "Quotient<Quotient<Int, Int>, Int>(Quotient<Int, Int>(1, 2), 3)"),
            (Quotient(1, Quotient(3, 4)), "Quotient<Int, Quotient<Int, Int>>(1, Quotient<Int, Int>(3, 4))")
        ] as Array<(any CustomDebugStringConvertible & MathematicalExpression & Sendable, String)>
    )
    internal func debugDescriptionSucceeds(
        value: any CustomDebugStringConvertible & MathematicalExpression & Sendable,
        debugDescription: String
    ) {
        #expect(value.debugDescription == debugDescription)
    }
}
