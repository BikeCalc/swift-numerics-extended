// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import NumericsExtended
import NumericsExtendedTestSupport
import Testing

@Suite("Canonicalized Sendable Tests")
internal struct CanonicalizedSendableTests {
    internal init() {}

    @Test(
        "Transferring between tasks preserves the value",
        arguments: [
            .init(1, 2),
            .init(2, 4),
            .init(2, -4)
        ] as Array<Fraction<Int>>
    )
    internal func transferPreservesValue(fraction: Fraction<Int>) async {
        let value: Canonicalized<Fraction<Int>> = .init(wrappedValue: fraction)
        let result: Canonicalized<Fraction<Int>> = await genericTransfer(value)
        #expect(result.wrappedValue.numerator == value.wrappedValue.numerator)
        #expect(result.wrappedValue.denominator == value.wrappedValue.denominator)
    }
}
