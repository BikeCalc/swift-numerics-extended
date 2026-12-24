// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Numerics
import NumericsExtended
import NumericsExtendedTestSupport
import Testing

@Suite("Complex Invertible Tests")
internal struct ComplexInvertibleTests {
    internal init() {}

    private static let reciprocalArguments: Array<(Complex<Double>, Complex<Double>)> = [
        (.init(1, 1), .init(0.5, -0.5)),
        (.init(-1, -1), .init(-0.5, 0.5)),
        (.init(2, 0), .init(0.5, 0)),
        (.init(0, 2), .init(0, -0.5))
    ]

    @Test(
        "Reciprocal",
        arguments: Self.reciprocalArguments
    )
    internal func reciprocal(
        value: Complex<Double>,
        expected: Complex<Double>
    ) {
        let result: Complex<Double>? = genericReciprocal(value)
        #expect(result == expected)
    }

    @Test(
        "Is invertible",
        arguments: Self.reciprocalArguments.map { $0.0 }
    )
    internal func isInvertible(value: Complex<Double>) {
        let result: Bool = genericIsInvertible(value)
        #expect(result == true)
    }
}
