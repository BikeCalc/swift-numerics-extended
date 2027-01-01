// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("AffineTransformation CustomDebugStringConvertible Tests")
internal struct AffineTransformationCustomDebugStringConvertibleTests {
    internal init() {}

    @Test(
        "Debug description succeeds",
        arguments: [
            (
                AffineTransformation(coefficient: 1, constant: 2),
                "AffineTransformation<Int, Int>(coefficient: 1, constant: 2)"
            ),
            (
                AffineTransformation(coefficient: -1, constant: 2),
                "AffineTransformation<Int, Int>(coefficient: -1, constant: 2)"
            ),
            (
                AffineTransformation(coefficient: 1, constant: -2),
                "AffineTransformation<Int, Int>(coefficient: 1, constant: -2)"
            ),
            (
                AffineTransformation(coefficient: -1, constant: -2),
                "AffineTransformation<Int, Int>(coefficient: -1, constant: -2)"
            ),
            (
                AffineTransformation(coefficient: Sum(1, 2), constant: 2),
                "AffineTransformation<Sum<Int, Int>, Int>(coefficient: Sum<Int, Int>(1, 2), constant: 2)"
            ),
            (
                AffineTransformation(coefficient: 1, constant: Sum(1, 2)),
                "AffineTransformation<Int, Sum<Int, Int>>(coefficient: 1, constant: Sum<Int, Int>(1, 2))"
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
