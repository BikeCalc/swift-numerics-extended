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

@Suite("Decimal128 RepresentableByZero Tests")
internal struct Decimal128RepresentableByZeroTests {
    internal init() {}

    @Test(
        "Nonzero values are not zero",
        arguments: [
            "1",
            "-1",
            "0.5",
            "-0.5"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func nonzeroValuesAreNotZero(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Bool = genericIsZero(value)
        #expect(result == false)
    }
}

// MARK: - NaN

extension Decimal128RepresentableByZeroTests {
    @Test("NaN is not zero")
    @available(anyAppleOS 26.0, *)
    internal func nanIsNotZero() {
        let result: Bool = genericIsZero(Decimal128.nan)
        #expect(result == false)
    }
}

// MARK: - Negative Infinity

extension Decimal128RepresentableByZeroTests {
    @Test("Negative infinity is not zero")
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityIsNotZero() {
        let result: Bool = genericIsZero(Decimal128.negativeInfinity)
        #expect(result == false)
    }
}

// MARK: - Negative Zero

extension Decimal128RepresentableByZeroTests {
    @Test("Negative zero is zero")
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroIsZero() {
        let result: Bool = genericIsZero(Decimal128.negativeZero)
        #expect(result == true)
        #expect(Decimal128.negativeZero.sign == .minus)
    }
}

// MARK: - Positive Infinity

extension Decimal128RepresentableByZeroTests {
    @Test("Positive infinity is not zero")
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinityIsNotZero() {
        let result: Bool = genericIsZero(Decimal128.infinity)
        #expect(result == false)
    }
}

// MARK: - Positive Zero

extension Decimal128RepresentableByZeroTests {
    @Test("Positive zero is zero")
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroIsZero() {
        let result: Bool = genericIsZero(Decimal128.zero)
        #expect(result == true)
        #expect(Decimal128.zero.sign == .plus)
    }
}

// MARK: - Signaling NaN

extension Decimal128RepresentableByZeroTests {
    @Test("Signaling NaN is not zero")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNIsNotZero() {
        let result: Bool = genericIsZero(Decimal128.signalingNaN)
        #expect(result == false)
    }
}
