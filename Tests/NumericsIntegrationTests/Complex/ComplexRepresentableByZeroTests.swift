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

@Suite("Complex RepresentableByZero Tests")
internal struct ComplexRepresentableByZeroTests {
    internal init() {}

    @Test(
        "Nonzero values are not zero",
        arguments: [
            .init(1, 0),
            .init(0, 1),
            .init(-1, -1)
        ] as Array<Complex<Double>>
    )
    internal func nonzeroValuesAreNotZero(value: Complex<Double>) {
        let result: Bool = genericIsZero(value)
        #expect(result == false)
    }
}

// MARK: - Infinity

extension ComplexRepresentableByZeroTests {
    @Test("Infinity is not zero")
    internal func infinityIsNotZero() {
        let result: Bool = genericIsZero(Complex<Double>.infinity)
        #expect(result == false)
    }
}

// MARK: - Negative Zero

extension ComplexRepresentableByZeroTests {
    @Test(
        "Negative zero is zero",
        arguments: [
            .negativeZero,
            .init(-0.0, 0.0),
            .init(0.0, -0.0),
            .init(-0.0, -0.0)
        ] as Array<Complex<Double>>
    )
    internal func negativeZeroIsZero(value: Complex<Double>) {
        let result: Bool = genericIsZero(value)
        #expect(result == true)
    }
}

// MARK: - Positive Zero

extension ComplexRepresentableByZeroTests {
    @Test("Positive zero is zero")
    internal func positiveZeroIsZero() {
        let value: Complex<Double> = genericZero()
        #expect(value == Complex<Double>(0, 0))
        let result: Bool = genericIsZero(value)
        #expect(result == true)
    }
}
