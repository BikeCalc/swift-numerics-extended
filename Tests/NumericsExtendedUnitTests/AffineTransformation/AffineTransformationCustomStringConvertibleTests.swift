// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("AffineTransformation CustomStringConvertible Tests")
internal struct AffineTransformationCustomStringConvertibleTests {
    internal init() {}

    @Test(
        "Description succeeds",
        arguments: [
            (AffineTransformation(coefficient: 1, constant: 2), "f(x) = 1 * x + 2"),
            (AffineTransformation(coefficient: -1, constant: 2), "f(x) = (-1) * x + 2"),
            (AffineTransformation(coefficient: 1, constant: -2), "f(x) = 1 * x + (-2)"),
            (AffineTransformation(coefficient: -1, constant: -2), "f(x) = (-1) * x + (-2)"),
            (AffineTransformation(coefficient: Sum(1, 2), constant: 2), "f(x) = (1 + 2) * x + 2"),
            (AffineTransformation(coefficient: 1, constant: Sum(1, 2)), "f(x) = 1 * x + (1 + 2)")
        ] as Array<(any CustomStringConvertible & MathematicalTransformation & Sendable, String)>
    )
    internal func descriptionSucceeds(
        value: any CustomStringConvertible & MathematicalTransformation & Sendable,
        expected: String
    ) {
        #expect(value.description == expected)
    }
}
