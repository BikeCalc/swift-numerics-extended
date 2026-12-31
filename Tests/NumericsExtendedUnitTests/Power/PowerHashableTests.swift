// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Power Hashable Tests")
internal struct PowerHashableTests {
    internal init() {}

    @Test(
        "Equal stored values produce equal hashes",
        arguments: [
            (.init(1, 2), .init(1, 2)),
            (.init(-1, 2), .init(-1, 2)),
            (.init(1, -2), .init(1, -2)),
            (.init(-1, -2), .init(-1, -2))
        ] as Array<(Power<Int, Int>, Power<Int, Int>)>
    )
    internal func equalStoredValuesProduceEqualHashes(
        lhs: Power<Int, Int>,
        rhs: Power<Int, Int>
    ) {
        #expect(lhs == rhs)
        #expect(lhs.hashValue == rhs.hashValue)
        #expect(Set([lhs, rhs]).count == 1)
    }

    @Test(
        "Equivalent representations remain distinct hash keys",
        arguments: [
            (.init(2, 4), .init(4, 2)),
            (.init(-2, 2), .init(2, 2)),
            (.init(-1, 3), .init(-1, 5)),
            (.init(2, -2), .init(4, -1))
        ] as Array<(Power<Int, Int>, Power<Int, Int>)>
    )
    internal func equivalentRepresentationsRemainDistinctHashKeys(
        lhs: Power<Int, Int>,
        rhs: Power<Int, Int>
    ) {
        #expect(lhs != rhs)
        #expect(Set([lhs, rhs]).count == 2)
    }
}
