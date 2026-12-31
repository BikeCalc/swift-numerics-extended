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

@Suite("Power Sendable Tests")
internal struct PowerSendableTests {
    internal init() {}

    @Test(
        "Transferring between tasks preserves the value",
        arguments: [
            .init(1, 2),
            .init(-1, 2),
            .init(1, -2),
            .init(-1, -2)
        ] as Array<Power<Int, Int>>
    )
    internal func transferPreservesValue(value: Power<Int, Int>) async {
        let result: Power<Int, Int> = await genericTransfer(value)
        #expect(result.base == value.base)
        #expect(result.exponent == value.exponent)
    }
}
