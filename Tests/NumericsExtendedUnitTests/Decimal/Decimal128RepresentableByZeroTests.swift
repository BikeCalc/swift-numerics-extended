// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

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
        #expect(value.isZero == false)
    }
}

// MARK: - NaN

extension Decimal128RepresentableByZeroTests {
    @Test("NaN is not zero")
    @available(anyAppleOS 26.0, *)
    internal func nanIsNotZero() {
        #expect(Decimal128.nan.isZero == false)
    }
}

// MARK: - Negative Zero

extension Decimal128RepresentableByZeroTests {
    @Test("Negative zero is zero")
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroIsZero() {
        #expect(Decimal128.negativeZero.isZero == true)
        #expect(Decimal128.negativeZero.sign == .minus)
    }
}

// MARK: - Positive Zero

extension Decimal128RepresentableByZeroTests {
    @Test("Positive zero is zero")
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroIsZero() {
        #expect(Decimal128.zero.isZero == true)
        #expect(Decimal128.zero.sign == .plus)
    }
}

// MARK: - Signaling NaN

extension Decimal128RepresentableByZeroTests {
    @Test("Signaling NaN is not zero")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNIsNotZero() {
        #expect(Decimal128.signalingNaN.isZero == false)
    }
}
