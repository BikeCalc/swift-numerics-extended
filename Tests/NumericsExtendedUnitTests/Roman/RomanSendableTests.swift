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

@Suite("Roman Sendable Tests")
internal struct RomanSendableTests {
    internal init() {}

    @Test(
        "Transferring between tasks preserves the value",
        arguments: [
            0,
            1,
            4,
            16,
            3_999
        ] as Array<Roman>
    )
    internal func transferPreservesValue(value: Roman) async {
        let result: Roman = await genericTransfer(value)
        #expect(result == value)
    }
}
