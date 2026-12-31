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

@Suite("Difference Sendable Tests")
internal struct DifferenceSendableTests {
    internal init() {}

    @Test(
        "Transferring between tasks preserves the value",
        arguments: [
            .init(1, 2),
            .init(-1, 2),
            .init(1, -2),
            .init(-1, -2)
        ] as Array<Difference<Int, Int>>
    )
    internal func transferPreservesValue(value: Difference<Int, Int>) async {
        let result: Difference<Int, Int> = await genericTransfer(value)
        #expect(result.minuend == value.minuend)
        #expect(result.subtrahend == value.subtrahend)
    }
}
