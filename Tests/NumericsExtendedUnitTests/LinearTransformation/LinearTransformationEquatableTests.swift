// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("LinearTransformation Equatable Tests")
internal struct LinearTransformationEquatableTests {
    internal init() {}

    private static let equalityArguments: [(LinearTransformation<Int>, LinearTransformation<Int>, Bool)] = [
        (.init(coefficient: 1), .init(coefficient: 1), true),
        (.init(coefficient: 1), .init(coefficient: 2), false),
        (.init(coefficient: -1), .init(coefficient: -1), true),
        (.init(coefficient: -1), .init(coefficient: 1), false)
    ]

    @Test(
        "Equality succeeds",
        arguments: Self.equalityArguments
    )
    internal func equalitySucceeds(
        lhs: LinearTransformation<Int>,
        rhs: LinearTransformation<Int>,
        expected: Bool
    ) {
        let result: Bool = lhs == rhs
        #expect(result == expected)
    }

    @Test(
        "Inequality succeeds",
        arguments: Self.equalityArguments
    )
    internal func inequalitySucceeds(
        lhs: LinearTransformation<Int>,
        rhs: LinearTransformation<Int>,
        expected: Bool
    ) {
        let result: Bool = lhs != rhs
        #expect(result == !expected)
    }

    @Test(
        "Is equal succeeds",
        arguments: Self.equalityArguments
    )
    internal func isEqualSucceeds(
        lhs: LinearTransformation<Int>,
        rhs: LinearTransformation<Int>,
        expected: Bool
    ) {
        let result: Bool = lhs.isEqual(to: rhs)
        #expect(result == expected)
    }

    @Test(
        "Is unequal succeeds",
        arguments: Self.equalityArguments
    )
    internal func isUnequalSucceeds(
        lhs: LinearTransformation<Int>,
        rhs: LinearTransformation<Int>,
        expected: Bool
    ) {
        let result: Bool = lhs.isUnequal(to: rhs)
        #expect(result == !expected)
    }
}
