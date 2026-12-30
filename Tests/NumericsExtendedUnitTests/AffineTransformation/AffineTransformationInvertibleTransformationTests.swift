// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("AffineTransformation InvertibleTransformation Tests")
internal struct AffineTransformationInvertibleTransformationTests {
    internal init() {}
}

// MARK: - Zero Constant

extension AffineTransformationInvertibleTransformationTests {
    @Test("Zero constant preserves negative zero in Double", arguments: [1, -1])
    internal func zeroConstantPreservesNegativeZeroInDouble(divisor: Int) {
        let value: AffineTransformation<Int, Quotient<Int, Int>> = .init(
            coefficient: 2,
            constant: .init(0, divisor)
        )
        let result: Double = value.inverseApplied(at: -0.0)
        let deferred: Double = value.inverse.applied(at: -0.0)
        #expect(result.isZero == true)
        #expect(result.sign == .minus)
        #expect(deferred.isZero == true)
        #expect(deferred.sign == .minus)
    }

    @Test("Zero constant preserves negative zero in Decimal128", arguments: [1, -1])
    @available(anyAppleOS 26.0, *)
    internal func zeroConstantPreservesNegativeZeroInDecimal128(divisor: Int) {
        let value: AffineTransformation<Int, Quotient<Int, Int>> = .init(
            coefficient: 2,
            constant: .init(0, divisor)
        )
        let result: Decimal128 = value.inverseApplied(at: -Decimal128.zero)
        let deferred: Decimal128 = value.inverse.applied(at: -Decimal128.zero)
        #expect(result.isZero == true)
        #expect(result.sign == .minus)
        #expect(deferred.isZero == true)
        #expect(deferred.sign == .minus)
    }
}
