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

@Suite("Pi Sendable Tests")
internal struct PiSendableTests {
    internal init() {}

    @Test("Transferring between tasks preserves the value")
    internal func transferPreservesValue() async {
        let value: Pi = .init()
        let result: Pi = await genericTransfer(value)
        #expect(result == value)
    }
}
