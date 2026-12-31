// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Product Equatable Tests")
internal struct ProductEquatableTests {
    internal init() {}

    private static let equalityArguments: [(Product<Int, Int>, Product<Int, Int>, Bool)] = [
        (.init(1, 2), .init(1, 2), true),
        (.init(1, 2), .init(1, 3), false),
        (.init(1, 2), .init(2, 1), false),
        (.init(-1, 2), .init(-1, 2), true),
        (.init(-1, 2), .init(-2, 2), false),
        (.init(-1, 2), .init(1, -2), false)
    ]

    @Test(
        "Equality succeeds",
        arguments: Self.equalityArguments
    )
    internal func equalitySucceeds(
        lhs: Product<Int, Int>,
        rhs: Product<Int, Int>,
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
        lhs: Product<Int, Int>,
        rhs: Product<Int, Int>,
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
        lhs: Product<Int, Int>,
        rhs: Product<Int, Int>,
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
        lhs: Product<Int, Int>,
        rhs: Product<Int, Int>,
        expected: Bool
    ) {
        let result: Bool = lhs.isUnequal(to: rhs)
        #expect(result == !expected)
    }
}
