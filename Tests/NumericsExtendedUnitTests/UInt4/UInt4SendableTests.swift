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

@Suite("UInt4 Sendable Tests")
internal struct UInt4SendableTests {
    internal init() {}

    private static let transferArguments: Array<UInt4> = [
        0,
        1,
        15
    ]

    @Test(
        "Transferring between tasks preserves the value",
        arguments: Self.transferArguments
    )
    internal func transferPreservesValue(value: UInt4) async {
        let result: UInt4 = await genericTransfer(value)
        #expect(result == value)
    }

    @Test(
        "Transferring between tasks preserves the words",
        arguments: Self.transferArguments
    )
    internal func transferPreservesWords(value: UInt4) async {
        let words: UInt4.Words = value.words
        let result: UInt4.Words = await genericTransfer(words)
        #expect(result.elementsEqual(words))
    }
}
