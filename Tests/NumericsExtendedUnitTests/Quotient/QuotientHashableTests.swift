// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Quotient Hashable Tests")
internal struct QuotientHashableTests {
    internal init() {}

    @Test(
        "Equal stored values produce equal hashes",
        arguments: [
            (.init(1, 2), .init(1, 2)),
            (.init(-1, 2), .init(-1, 2)),
            (.init(1, -2), .init(1, -2)),
            (.init(-1, -2), .init(-1, -2))
        ] as Array<(Quotient<Int, Int>, Quotient<Int, Int>)>
    )
    internal func equalStoredValuesProduceEqualHashes(
        lhs: Quotient<Int, Int>,
        rhs: Quotient<Int, Int>
    ) {
        #expect(lhs == rhs)
        #expect(lhs.hashValue == rhs.hashValue)
        #expect(Set([lhs, rhs]).count == 1)
    }

    @Test(
        "Equivalent representations remain distinct hash keys",
        arguments: [
            (.init(1, 2), .init(2, 4)),
            (.init(-1, 2), .init(1, -2)),
            (.init(-1, 2), .init(-2, 4)),
            (.init(1, 2), .init(-1, -2))
        ] as Array<(Quotient<Int, Int>, Quotient<Int, Int>)>
    )
    internal func equivalentRepresentationsRemainDistinctHashKeys(
        lhs: Quotient<Int, Int>,
        rhs: Quotient<Int, Int>
    ) {
        #expect(lhs != rhs)
        #expect(Set([lhs, rhs]).count == 2)
    }
}
