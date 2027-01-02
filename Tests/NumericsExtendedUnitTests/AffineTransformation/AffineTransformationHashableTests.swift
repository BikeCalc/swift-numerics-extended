// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("AffineTransformation Hashable Tests")
internal struct AffineTransformationHashableTests {
    internal init() {}

    internal typealias FractionalTransformation = AffineTransformation<Quotient<Int, Int>, Int>

    @Test(
        "Equal stored values produce equal hashes",
        arguments: [
            .init(coefficient: 1, constant: 2),
            .init(coefficient: -1, constant: 2),
            .init(coefficient: 1, constant: -2),
            .init(coefficient: -1, constant: -2)
        ] as Array<AffineTransformation<Int, Int>>
    )
    internal func equalStoredValuesProduceEqualHashes(lhs: AffineTransformation<Int, Int>) {
        let rhs: AffineTransformation<Int, Int> = .init(
            coefficient: lhs.coefficient,
            constant: lhs.constant
        )
        #expect(lhs == rhs)
        #expect(lhs.hashValue == rhs.hashValue)
        #expect(Set([lhs, rhs]).count == 1)
    }

    @Test(
        "Equivalent representations remain distinct hash keys",
        arguments: [
            (.init(coefficient: .init(1, 2), constant: 2), .init(coefficient: .init(2, 4), constant: 2)),
            (.init(coefficient: .init(-1, 2), constant: 2), .init(coefficient: .init(-2, 4), constant: 2))
        ] as Array<(Self.FractionalTransformation, Self.FractionalTransformation)>
    )
    internal func equivalentRepresentationsRemainDistinctHashKeys(
        lhs: Self.FractionalTransformation,
        rhs: Self.FractionalTransformation
    ) {
        #expect(lhs != rhs)
        #expect(Set([lhs, rhs]).count == 2)
    }
}
