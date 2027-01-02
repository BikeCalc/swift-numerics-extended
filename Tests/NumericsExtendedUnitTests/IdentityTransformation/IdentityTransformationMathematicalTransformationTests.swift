// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("IdentityTransformation MathematicalTransformation Tests")
internal struct IdentityTransformationMathematicalTransformationTests {
    internal init() {}

    private static let applicationArguments: [Int] = [1, -1, 2, -2]

    @Test(
        "Application at Double succeeds",
        arguments: Self.applicationArguments
    )
    internal func applicationAtDoubleSucceeds(input: Int) {
        let value: IdentityTransformation = .init()
        let result: Double = value.applied(at: Double(input))
        #expect(result == Double(input))
    }

    @Test(
        "Application at Decimal128 succeeds",
        arguments: Self.applicationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func applicationAtDecimal128Succeeds(input: Int) {
        let value: IdentityTransformation = .init()
        let result: Decimal128 = value.applied(at: Decimal128(input))
        #expect(result == Decimal128(input))
    }

    @Test("Identity is strictly increasing")
    internal func strictlyIncreasing() {
        let value: IdentityTransformation = .init()
        let result: Monotonicity? = value.monotonicity(as: Double.self)
        #expect(result == .strictlyIncreasing)
    }
}

// MARK: - NaN

extension IdentityTransformationMathematicalTransformationTests {
    @Test("Application preserves NaN")
    internal func applicationPreservesNaN() {
        let value: IdentityTransformation = .init()
        let input: Double = .nan
        let result: Double = value.applied(at: input)
        #expect(result.isNaN == true)
    }
}

// MARK: - Negative Infinity

extension IdentityTransformationMathematicalTransformationTests {
    @Test("Application preserves negative infinity")
    internal func applicationPreservesNegativeInfinity() {
        let value: IdentityTransformation = .init()
        let input: Double = .negativeInfinity
        let result: Double = value.applied(at: input)
        #expect(result == input)
    }
}

// MARK: - Negative Zero

extension IdentityTransformationMathematicalTransformationTests {
    @Test("Application preserves negative zero")
    internal func applicationPreservesNegativeZero() {
        let value: IdentityTransformation = .init()
        let input: Double = .negativeZero
        let result: Double = value.applied(at: input)
        #expect(result.isZero == true)
        #expect(result.sign == .minus)
    }
}

// MARK: - Positive Infinity

extension IdentityTransformationMathematicalTransformationTests {
    @Test("Application preserves positive infinity")
    internal func applicationPreservesPositiveInfinity() {
        let value: IdentityTransformation = .init()
        let input: Double = .infinity
        let result: Double = value.applied(at: input)
        #expect(result == input)
    }
}

// MARK: - Positive Zero

extension IdentityTransformationMathematicalTransformationTests {
    @Test("Application preserves positive zero")
    internal func applicationPreservesPositiveZero() {
        let value: IdentityTransformation = .init()
        let input: Double = .zero
        let result: Double = value.applied(at: input)
        #expect(result.isZero == true)
        #expect(result.sign == .plus)
    }
}

// MARK: - Signaling NaN

extension IdentityTransformationMathematicalTransformationTests {
    @Test("Application preserves signaling NaN")
    internal func applicationPreservesSignalingNaN() {
        let value: IdentityTransformation = .init()
        let input: Double = .signalingNaN
        let result: Double = value.applied(at: input)
        #expect(result.isSignalingNaN == true)
    }
}
