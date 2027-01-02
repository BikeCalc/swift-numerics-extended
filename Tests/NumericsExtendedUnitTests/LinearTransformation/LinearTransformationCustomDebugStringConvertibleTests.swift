// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("LinearTransformation CustomDebugStringConvertible Tests")
internal struct LinearTransformationCustomDebugStringConvertibleTests {
    internal init() {}

    @Test(
        "Debug description succeeds",
        arguments: [
            (LinearTransformation(coefficient: 1), "LinearTransformation<Int>(coefficient: 1)"),
            (LinearTransformation(coefficient: -1), "LinearTransformation<Int>(coefficient: -1)"),
            (LinearTransformation(coefficient: 2), "LinearTransformation<Int>(coefficient: 2)"),
            (LinearTransformation(coefficient: -2), "LinearTransformation<Int>(coefficient: -2)"),
            (
                LinearTransformation(coefficient: Sum(1, 2)),
                "LinearTransformation<Sum<Int, Int>>(coefficient: Sum<Int, Int>(1, 2))"
            )
        ] as Array<(any CustomDebugStringConvertible & MathematicalTransformation & Sendable, String)>
    )
    internal func debugDescriptionSucceeds(
        value: any CustomDebugStringConvertible & MathematicalTransformation & Sendable,
        expected: String
    ) {
        #expect(value.debugDescription == expected)
    }
}
