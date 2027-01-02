// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("LinearTransformation Hashable Tests")
internal struct LinearTransformationHashableTests {
    internal init() {}

    @Test(
        "Equal stored values produce equal hashes",
        arguments: [
            (.init(coefficient: 1), .init(coefficient: 1)),
            (.init(coefficient: -1), .init(coefficient: -1)),
            (.init(coefficient: 2), .init(coefficient: 2)),
            (.init(coefficient: -2), .init(coefficient: -2))
        ] as Array<(LinearTransformation<Int>, LinearTransformation<Int>)>
    )
    internal func equalStoredValuesProduceEqualHashes(
        lhs: LinearTransformation<Int>,
        rhs: LinearTransformation<Int>
    ) {
        #expect(lhs == rhs)
        #expect(lhs.hashValue == rhs.hashValue)
        #expect(Set([lhs, rhs]).count == 1)
    }

    @Test(
        "Equivalent representations remain distinct hash keys",
        arguments: [
            (.init(coefficient: .init(1, 2)), .init(coefficient: .init(2, 4))),
            (.init(coefficient: .init(-1, 2)), .init(coefficient: .init(-2, 4)))
        ] as Array<(LinearTransformation<Quotient<Int, Int>>, LinearTransformation<Quotient<Int, Int>>)>
    )
    internal func equivalentRepresentationsRemainDistinctHashKeys(
        lhs: LinearTransformation<Quotient<Int, Int>>,
        rhs: LinearTransformation<Quotient<Int, Int>>
    ) {
        #expect(lhs != rhs)
        #expect(Set([lhs, rhs]).count == 2)
    }
}
