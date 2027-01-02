// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("IdentityTransformation InvertibleTransformation Tests")
internal struct IdentityTransformationInvertibleTransformationTests {
    internal init() {}

    private static let inverseArguments: [Int] = [1, -1, 2, -2]

    @Test(
        "Inverse application at Double succeeds",
        arguments: Self.inverseArguments
    )
    internal func inverseApplicationAtDoubleSucceeds(input: Int) {
        let value: IdentityTransformation = .init()
        let result: Double = value.inverseApplied(at: Double(input))
        #expect(result == Double(input))
        #expect(value.inverse.applied(at: Double(input)) == result)
    }

    @Test(
        "Inverse application at Decimal128 succeeds",
        arguments: Self.inverseArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func inverseApplicationAtDecimal128Succeeds(input: Int) {
        let value: IdentityTransformation = .init()
        let result: Decimal128 = value.inverseApplied(at: Decimal128(input))
        #expect(result == Decimal128(input))
        #expect(value.inverse.applied(at: Decimal128(input)) == result)
    }

    @Test("Inverting twice restores the original transformation")
    internal func invertingTwiceRestoresOriginalTransformation() {
        let value: IdentityTransformation = .init()
        let inverse: IdentityTransformation = value.inverse
        let result: IdentityTransformation = inverse.inverse
        #expect(result == value)
    }
}

// MARK: - NaN

extension IdentityTransformationInvertibleTransformationTests {
    @Test("Inverse application preserves NaN")
    internal func inverseApplicationPreservesNaN() {
        let value: IdentityTransformation = .init()
        let input: Double = .nan
        let result: Double = value.inverseApplied(at: input)
        #expect(result.isNaN == true)
    }
}

// MARK: - Negative Infinity

extension IdentityTransformationInvertibleTransformationTests {
    @Test("Inverse application preserves negative infinity")
    internal func inverseApplicationPreservesNegativeInfinity() {
        let value: IdentityTransformation = .init()
        let input: Double = .negativeInfinity
        let result: Double = value.inverseApplied(at: input)
        #expect(result == input)
    }
}

// MARK: - Negative Zero

extension IdentityTransformationInvertibleTransformationTests {
    @Test("Inverse application preserves negative zero")
    internal func inverseApplicationPreservesNegativeZero() {
        let value: IdentityTransformation = .init()
        let input: Double = .negativeZero
        let result: Double = value.inverseApplied(at: input)
        #expect(result.isZero == true)
        #expect(result.sign == .minus)
    }
}

// MARK: - Positive Infinity

extension IdentityTransformationInvertibleTransformationTests {
    @Test("Inverse application preserves positive infinity")
    internal func inverseApplicationPreservesPositiveInfinity() {
        let value: IdentityTransformation = .init()
        let input: Double = .infinity
        let result: Double = value.inverseApplied(at: input)
        #expect(result == input)
    }
}

// MARK: - Positive Zero

extension IdentityTransformationInvertibleTransformationTests {
    @Test("Inverse application preserves positive zero")
    internal func inverseApplicationPreservesPositiveZero() {
        let value: IdentityTransformation = .init()
        let input: Double = .zero
        let result: Double = value.inverseApplied(at: input)
        #expect(result.isZero == true)
        #expect(result.sign == .plus)
    }
}

// MARK: - Signaling NaN

extension IdentityTransformationInvertibleTransformationTests {
    @Test("Inverse application preserves signaling NaN")
    internal func inverseApplicationPreservesSignalingNaN() {
        let value: IdentityTransformation = .init()
        let input: Double = .signalingNaN
        let result: Double = value.inverseApplied(at: input)
        #expect(result.isSignalingNaN == true)
    }
}
