// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("AffineTransformation MathematicalTransformation Tests")
internal struct AffineTransformationMathematicalTransformationTests {
    internal init() {}
}

// MARK: - Zero Constant

extension AffineTransformationMathematicalTransformationTests {
    @Test("Zero constant preserves negative zero in Double", arguments: [1, -1])
    internal func zeroConstantPreservesNegativeZeroInDouble(divisor: Int) {
        let value: AffineTransformation<Int, Quotient<Int, Int>> = .init(
            coefficient: 2,
            constant: .init(0, divisor)
        )
        let result: Double = value.applied(at: -0.0)
        #expect(result.isZero == true)
        #expect(result.sign == .minus)
    }

    @Test("Zero constant preserves negative zero in Decimal128", arguments: [1, -1])
    @available(anyAppleOS 26.0, *)
    internal func zeroConstantPreservesNegativeZeroInDecimal128(divisor: Int) {
        let value: AffineTransformation<Int, Quotient<Int, Int>> = .init(
            coefficient: 2,
            constant: .init(0, divisor)
        )
        let result: Decimal128 = value.applied(at: -Decimal128.zero)
        #expect(result.isZero == true)
        #expect(result.sign == .minus)
    }
}
