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

@Suite("Fraction Sendable Tests")
internal struct FractionSendableTests {
    internal init() {}

    @Test(
        "Transferring between tasks preserves the value",
        arguments: [
            .init(1, 2),
            .init(2, 4),
            .init(2, -4)
        ] as Array<Fraction<Int>>
    )
    internal func transferPreservesValue(value: Fraction<Int>) async {
        let result: Fraction<Int> = await genericTransfer(value)
        #expect(result.numerator == value.numerator)
        #expect(result.denominator == value.denominator)
    }
}
