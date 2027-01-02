// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("IdentityTransformation ResolvableTransformation Tests")
internal struct IdentityTransformationResolvableTransformationTests {
    internal init() {}

    @Test("Resolution preserves identity")
    internal func identity() {
        let result: ResolvedTransformation<Double> = IdentityTransformation().resolved(as: Double.self)
        #expect(result.inverse == result)
        #expect(result.applied(at: 2) == 2)
        #expect(result.inverseApplied(at: 2) == 2)
        #expect(result.injectivity == .injective)
        #expect(result.linearity == .linear)
        #expect(result.monotonicity == .strictlyIncreasing)
    }
}

// MARK: - Negative Zero

extension IdentityTransformationResolvableTransformationTests {
    @Test("Negative zero is preserved")
    internal func negativeZero() {
        let result: ResolvedTransformation<Double> = IdentityTransformation().resolved(as: Double.self)
        let forward: Double = result.applied(at: .negativeZero)
        let inverse: Double = result.inverseApplied(at: .negativeZero)
        #expect(forward.isZero == true)
        #expect(forward.sign == .minus)
        #expect(inverse.isZero == true)
        #expect(inverse.sign == .minus)
    }
}

// MARK: - Signaling NaN

extension IdentityTransformationResolvableTransformationTests {
    @Test("Signaling NaN is preserved")
    internal func signalingNaN() {
        let result: ResolvedTransformation<Double> = IdentityTransformation().resolved(as: Double.self)
        #expect(result.applied(at: .signalingNaN).isSignalingNaN == true)
        #expect(result.inverseApplied(at: .signalingNaN).isSignalingNaN == true)
    }
}
