// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Double RepresentableBySignalingNaN Tests")
internal struct DoubleRepresentableBySignalingNaNTests {
    internal init() {}
}

// MARK: - NaN

extension DoubleRepresentableBySignalingNaNTests {
    @Test("Quiet NaN is not a signaling NaN")
    internal func quietNaNIsNotSignalingNaN() {
        #expect(Double.nan.isSignalingNaN == false)
    }
}

// MARK: - Negative Infinity

extension DoubleRepresentableBySignalingNaNTests {
    @Test("Negative infinity is not a signaling NaN")
    internal func negativeInfinityIsNotSignalingNaN() {
        #expect(Double.negativeInfinity.isSignalingNaN == false)
    }
}

// MARK: - Negative Zero

extension DoubleRepresentableBySignalingNaNTests {
    @Test("Negative zero is not a signaling NaN")
    internal func negativeZeroIsNotSignalingNaN() {
        #expect(Double.negativeZero.isSignalingNaN == false)
    }
}

// MARK: - Positive Infinity

extension DoubleRepresentableBySignalingNaNTests {
    @Test("Positive infinity is not a signaling NaN")
    internal func positiveInfinityIsNotSignalingNaN() {
        #expect(Double.infinity.isSignalingNaN == false)
    }
}

// MARK: - Positive Zero

extension DoubleRepresentableBySignalingNaNTests {
    @Test("Positive zero is not a signaling NaN")
    internal func positiveZeroIsNotSignalingNaN() {
        #expect(Double.zero.isSignalingNaN == false)
    }
}

// MARK: - Signaling NaN

extension DoubleRepresentableBySignalingNaNTests {
    @Test("Signaling NaN is a signaling NaN")
    internal func signalingNaNIsSignalingNaN() {
        #expect(Double.signalingNaN.isSignalingNaN == true)
    }
}
