// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 RepresentableByInfinity Tests")
internal struct Decimal128RepresentableByInfinityTests {
    internal init() {}

    @Test(
        "Finite values are finite",
        arguments: [
            "1",
            "-1",
            "0.5",
            "-0.5"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func finiteValuesAreFinite(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        #expect(value.isFinite == true)
        #expect(value.isInfinite == false)
    }
}

// MARK: - NaN

extension Decimal128RepresentableByInfinityTests {
    @Test("NaN is neither finite nor infinite")
    @available(anyAppleOS 26.0, *)
    internal func nanIsNeitherFiniteNorInfinite() {
        #expect(Decimal128.nan.isFinite == false)
        #expect(Decimal128.nan.isInfinite == false)
    }
}

// MARK: - Negative Infinity

extension Decimal128RepresentableByInfinityTests {
    @Test("Negative infinity is infinite")
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityIsInfinite() {
        #expect(Decimal128.negativeInfinity.isFinite == false)
        #expect(Decimal128.negativeInfinity.isInfinite == true)
    }

    @Test("Negative infinity equals negated infinity")
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityEqualsNegatedInfinity() {
        #expect(Decimal128.negativeInfinity == -Decimal128.infinity)
    }
}

// MARK: - Negative Zero

extension Decimal128RepresentableByInfinityTests {
    @Test("Negative zero is finite")
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroIsFinite() {
        #expect(Decimal128.negativeZero.isFinite == true)
        #expect(Decimal128.negativeZero.isInfinite == false)
    }
}

// MARK: - Positive Infinity

extension Decimal128RepresentableByInfinityTests {
    @Test("Positive infinity is infinite")
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinityIsInfinite() {
        #expect(Decimal128.infinity.isFinite == false)
        #expect(Decimal128.infinity.isInfinite == true)
    }
}

// MARK: - Positive Zero

extension Decimal128RepresentableByInfinityTests {
    @Test("Positive zero is finite")
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroIsFinite() {
        #expect(Decimal128.zero.isFinite == true)
        #expect(Decimal128.zero.isInfinite == false)
    }
}

// MARK: - Signaling NaN

extension Decimal128RepresentableByInfinityTests {
    @Test("Signaling NaN is neither finite nor infinite")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNIsNeitherFiniteNorInfinite() {
        #expect(Decimal128.signalingNaN.isFinite == false)
        #expect(Decimal128.signalingNaN.isInfinite == false)
    }
}
