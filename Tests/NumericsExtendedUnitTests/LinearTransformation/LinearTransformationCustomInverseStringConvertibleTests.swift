// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import ExperimentalNumericTransformations
@testable import NumericsExtended

@Suite("LinearTransformation CustomInverseStringConvertible Tests")
internal struct LinearTransformationCustomInverseStringConvertibleTests {
    internal init() {}

    @Test(
        "Inverse description succeeds",
        arguments: [
            (LinearTransformation(coefficient: 1), "f⁻¹(x) = x / 1"),
            (LinearTransformation(coefficient: -1), "f⁻¹(x) = x / (-1)"),
            (LinearTransformation(coefficient: 2), "f⁻¹(x) = x / 2"),
            (LinearTransformation(coefficient: -2), "f⁻¹(x) = x / (-2)"),
            (LinearTransformation(coefficient: Sum(1, 2)), "f⁻¹(x) = x / (1 + 2)")
        ] as Array<(any CustomInverseStringConvertible & MathematicalTransformation & Sendable, String)>
    )
    internal func inverseDescriptionSucceeds(
        value: any CustomInverseStringConvertible & MathematicalTransformation & Sendable,
        expected: String
    ) {
        #expect(value.inverseDescription == expected)
    }
}
