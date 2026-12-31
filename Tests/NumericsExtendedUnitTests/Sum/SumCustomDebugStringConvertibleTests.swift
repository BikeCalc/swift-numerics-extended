// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Sum CustomDebugStringConvertible Tests")
internal struct SumCustomDebugStringConvertibleTests {
    internal init() {}

    @Test(
        "Debug description succeeds",
        arguments: [
            (Sum(1, 2), "Sum<Int, Int>(1, 2)"),
            (Sum(-1, 2), "Sum<Int, Int>(-1, 2)"),
            (Sum(1, -2), "Sum<Int, Int>(1, -2)"),
            (Sum(-1, -2), "Sum<Int, Int>(-1, -2)"),
            (Sum(Sum(1, 2), 3), "Sum<Sum<Int, Int>, Int>(Sum<Int, Int>(1, 2), 3)"),
            (Sum(1, Sum(3, 4)), "Sum<Int, Sum<Int, Int>>(1, Sum<Int, Int>(3, 4))")
        ] as Array<(any CustomDebugStringConvertible & MathematicalExpression & Sendable, String)>
    )
    internal func debugDescriptionSucceeds(
        value: any CustomDebugStringConvertible & MathematicalExpression & Sendable,
        debugDescription: String
    ) {
        #expect(value.debugDescription == debugDescription)
    }
}
