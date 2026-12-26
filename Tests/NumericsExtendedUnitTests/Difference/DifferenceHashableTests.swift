// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Difference Hashable Tests")
internal struct DifferenceHashableTests {
    internal init() {}

    @Test(
        "Equal stored values produce equal hashes",
        arguments: [
            (.init(1, 2), .init(1, 2)),
            (.init(-1, 2), .init(-1, 2)),
            (.init(1, -2), .init(1, -2)),
            (.init(-1, -2), .init(-1, -2))
        ] as Array<(Difference<Int, Int>, Difference<Int, Int>)>
    )
    internal func equalStoredValuesProduceEqualHashes(
        lhs: Difference<Int, Int>,
        rhs: Difference<Int, Int>
    ) {
        #expect(lhs == rhs)
        #expect(lhs.hashValue == rhs.hashValue)
        #expect(Set([lhs, rhs]).count == 1)
    }

    @Test(
        "Equivalent representations remain distinct hash keys",
        arguments: [
            (.init(1, 2), .init(2, 3)),
            (.init(-1, 2), .init(1, 4)),
            (.init(-1, 2), .init(-2, 1)),
            (.init(1, 2), .init(-1, 0))
        ] as Array<(Difference<Int, Int>, Difference<Int, Int>)>
    )
    internal func equivalentRepresentationsRemainDistinctHashKeys(
        lhs: Difference<Int, Int>,
        rhs: Difference<Int, Int>
    ) {
        #expect(lhs != rhs)
        #expect(Set([lhs, rhs]).count == 2)
    }
}
