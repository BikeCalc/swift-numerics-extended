// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import NumericsExtendedTestSupport
import Testing

@testable import NumericsExtended

@Suite("Double RepresentableByZero Tests")
internal struct DoubleRepresentableByZeroTests {
    internal init() {}

    @Test(
        "Nonzero values are not zero",
        arguments: [
            1.0,
            -1.0,
            0.5,
            -0.5
        ] as Array<Double>
    )
    internal func nonzeroValuesAreNotZero(value: Double) {
        let result: Bool = genericIsZero(value)
        #expect(result == false)
    }
}

// MARK: - NaN

extension DoubleRepresentableByZeroTests {
    @Test("NaN is not zero")
    internal func nanIsNotZero() {
        let result: Bool = genericIsZero(Double.nan)
        #expect(result == false)
    }
}

// MARK: - Negative Infinity

extension DoubleRepresentableByZeroTests {
    @Test("Negative infinity is not zero")
    internal func negativeInfinityIsNotZero() {
        let result: Bool = genericIsZero(Double.negativeInfinity)
        #expect(result == false)
    }
}

// MARK: - Negative Zero

extension DoubleRepresentableByZeroTests {
    @Test("Negative zero is zero")
    internal func negativeZeroIsZero() {
        let result: Bool = genericIsZero(Double.negativeZero)
        #expect(result == true)
        #expect(Double.negativeZero.sign == .minus)
    }
}

// MARK: - Positive Infinity

extension DoubleRepresentableByZeroTests {
    @Test("Positive infinity is not zero")
    internal func positiveInfinityIsNotZero() {
        let result: Bool = genericIsZero(Double.infinity)
        #expect(result == false)
    }
}

// MARK: - Positive Zero

extension DoubleRepresentableByZeroTests {
    @Test("Positive zero is zero")
    internal func positiveZeroIsZero() {
        let result: Bool = genericIsZero(Double.zero)
        #expect(result == true)
        #expect(Double.zero.sign == .plus)
    }
}

// MARK: - Signaling NaN

extension DoubleRepresentableByZeroTests {
    @Test("Signaling NaN is not zero")
    internal func signalingNaNIsNotZero() {
        let result: Bool = genericIsZero(Double.signalingNaN)
        #expect(result == false)
    }
}
