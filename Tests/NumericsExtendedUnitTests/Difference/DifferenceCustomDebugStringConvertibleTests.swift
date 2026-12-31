// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Difference CustomDebugStringConvertible Tests")
internal struct DifferenceCustomDebugStringConvertibleTests {
    internal init() {}

    @Test(
        "Debug description succeeds",
        arguments: [
            (Difference(1, 2), "Difference<Int, Int>(1, 2)"),
            (Difference(-1, 2), "Difference<Int, Int>(-1, 2)"),
            (Difference(1, -2), "Difference<Int, Int>(1, -2)"),
            (Difference(-1, -2), "Difference<Int, Int>(-1, -2)"),
            (Difference(Difference(1, 2), 3), "Difference<Difference<Int, Int>, Int>(Difference<Int, Int>(1, 2), 3)"),
            (Difference(1, Difference(3, 4)), "Difference<Int, Difference<Int, Int>>(1, Difference<Int, Int>(3, 4))")
        ] as Array<(any CustomDebugStringConvertible & MathematicalExpression & Sendable, String)>
    )
    internal func debugDescriptionSucceeds(
        value: any CustomDebugStringConvertible & MathematicalExpression & Sendable,
        debugDescription: String
    ) {
        #expect(value.debugDescription == debugDescription)
    }
}
