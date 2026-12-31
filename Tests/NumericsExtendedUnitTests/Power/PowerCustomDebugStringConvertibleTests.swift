// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Power CustomDebugStringConvertible Tests")
internal struct PowerCustomDebugStringConvertibleTests {
    internal init() {}

    @Test(
        "Debug description succeeds",
        arguments: [
            (Power(1, 2), "Power<Int, Int>(1, 2)"),
            (Power(-1, 2), "Power<Int, Int>(-1, 2)"),
            (Power(1, -2), "Power<Int, Int>(1, -2)"),
            (Power(-1, -2), "Power<Int, Int>(-1, -2)"),
            (Power(Power(2, 3), 4), "Power<Power<Int, Int>, Int>(Power<Int, Int>(2, 3), 4)")
        ] as Array<(any CustomDebugStringConvertible & MathematicalExpression & Sendable, String)>
    )
    internal func debugDescriptionSucceeds(
        value: any CustomDebugStringConvertible & MathematicalExpression & Sendable,
        debugDescription: String
    ) {
        #expect(value.debugDescription == debugDescription)
    }
}
