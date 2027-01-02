// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("AffineTransformation Equatable Tests")
internal struct AffineTransformationEquatableTests {
    internal init() {}

    internal typealias Value = AffineTransformation<Int, Int>

    private static let equalityArguments: Array<(Self.Value, Self.Value, Bool)> = [
        (.init(coefficient: 1, constant: 2), .init(coefficient: 1, constant: 2), true),
        (.init(coefficient: 1, constant: 2), .init(coefficient: 1, constant: 3), false),
        (.init(coefficient: 1, constant: 2), .init(coefficient: 2, constant: 1), false),
        (.init(coefficient: -1, constant: 2), .init(coefficient: -1, constant: 2), true),
        (.init(coefficient: -1, constant: 2), .init(coefficient: -2, constant: 2), false),
        (.init(coefficient: -1, constant: 2), .init(coefficient: 2, constant: -1), false)
    ]

    @Test(
        "Equality succeeds",
        arguments: Self.equalityArguments
    )
    internal func equalitySucceeds(
        lhs: Self.Value,
        rhs: Self.Value,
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
        lhs: Self.Value,
        rhs: Self.Value,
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
        lhs: Self.Value,
        rhs: Self.Value,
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
        lhs: Self.Value,
        rhs: Self.Value,
        expected: Bool
    ) {
        let result: Bool = lhs.isUnequal(to: rhs)
        #expect(result == !expected)
    }
}
