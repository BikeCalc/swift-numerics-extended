// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 RepresentableByNaN Tests")
internal struct Decimal128RepresentableByNaNTests {
    internal init() {}
}

// MARK: - NaN

extension Decimal128RepresentableByNaNTests {
    @Test("NaN is NaN")
    @available(anyAppleOS 26.0, *)
    internal func nanIsNaN() {
        #expect(Decimal128.nan.isNaN == true)
    }
}

// MARK: - Negative Infinity

extension Decimal128RepresentableByNaNTests {
    @Test("Negative infinity is not NaN")
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityIsNotNaN() {
        #expect(Decimal128.negativeInfinity.isNaN == false)
    }
}

// MARK: - Negative Zero

extension Decimal128RepresentableByNaNTests {
    @Test("Negative zero is not NaN")
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroIsNotNaN() {
        #expect(Decimal128.negativeZero.isNaN == false)
    }
}

// MARK: - Positive Infinity

extension Decimal128RepresentableByNaNTests {
    @Test("Positive infinity is not NaN")
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinityIsNotNaN() {
        #expect(Decimal128.infinity.isNaN == false)
    }
}

// MARK: - Positive Zero

extension Decimal128RepresentableByNaNTests {
    @Test("Positive zero is not NaN")
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroIsNotNaN() {
        #expect(Decimal128.zero.isNaN == false)
    }
}

// MARK: - Signaling NaN

extension Decimal128RepresentableByNaNTests {
    @Test("Signaling NaN is NaN")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNIsNaN() {
        #expect(Decimal128.signalingNaN.isNaN == true)
    }
}
