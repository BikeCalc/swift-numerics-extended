// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 RepresentableBySignalingNaN Tests")
internal struct Decimal128RepresentableBySignalingNaNTests {
    internal init() {}
}

// MARK: - NaN

extension Decimal128RepresentableBySignalingNaNTests {
    @Test("NaN is not a signaling NaN")
    @available(anyAppleOS 26.0, *)
    internal func nanIsNotSignalingNaN() {
        #expect(Decimal128.nan.isSignalingNaN == false)
    }
}

// MARK: - Negative Infinity

extension Decimal128RepresentableBySignalingNaNTests {
    @Test("Negative infinity is not a signaling NaN")
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityIsNotSignalingNaN() {
        #expect(Decimal128.negativeInfinity.isSignalingNaN == false)
    }
}

// MARK: - Negative Zero

extension Decimal128RepresentableBySignalingNaNTests {
    @Test("Negative zero is not a signaling NaN")
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroIsNotSignalingNaN() {
        #expect(Decimal128.negativeZero.isSignalingNaN == false)
    }
}

// MARK: - Positive Infinity

extension Decimal128RepresentableBySignalingNaNTests {
    @Test("Positive infinity is not a signaling NaN")
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinityIsNotSignalingNaN() {
        #expect(Decimal128.infinity.isSignalingNaN == false)
    }
}

// MARK: - Positive Zero

extension Decimal128RepresentableBySignalingNaNTests {
    @Test("Positive zero is not a signaling NaN")
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroIsNotSignalingNaN() {
        #expect(Decimal128.zero.isSignalingNaN == false)
    }
}

// MARK: - Signaling NaN

extension Decimal128RepresentableBySignalingNaNTests {
    @Test("Signaling NaN is a signaling NaN")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNIsSignalingNaN() {
        #expect(Decimal128.signalingNaN.isSignalingNaN == true)
    }
}
