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

@Suite("Int4 Sendable Tests")
internal struct Int4SendableTests {
    internal init() {}

    private static let transferArguments: Array<Int4> = [
        -8,
        -1,
        0,
        1,
        7
    ]

    @Test(
        "Transferring between tasks preserves the value",
        arguments: Self.transferArguments
    )
    internal func transferPreservesValue(value: Int4) async {
        let result: Int4 = await genericTransfer(value)
        #expect(result == value)
    }

    @Test(
        "Transferring between tasks preserves the words",
        arguments: Self.transferArguments
    )
    internal func transferPreservesWords(value: Int4) async {
        let words: Int4.Words = value.words
        let result: Int4.Words = await genericTransfer(words)
        #expect(result.elementsEqual(words))
    }
}
