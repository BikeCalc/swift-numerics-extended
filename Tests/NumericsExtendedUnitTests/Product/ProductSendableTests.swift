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

@Suite("Product Sendable Tests")
internal struct ProductSendableTests {
    internal init() {}

    @Test(
        "Transferring between tasks preserves the value",
        arguments: [
            .init(1, 2),
            .init(-1, 2),
            .init(1, -2),
            .init(-1, -2)
        ] as Array<Product<Int, Int>>
    )
    internal func transferPreservesValue(value: Product<Int, Int>) async {
        let result: Product<Int, Int> = await genericTransfer(value)
        #expect(result.multiplicand == value.multiplicand)
        #expect(result.multiplier == value.multiplier)
    }
}
