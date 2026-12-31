// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("AnyMathematicalExpression Equatable Tests")
internal struct AnyMathematicalExpressionEquatableTests {
    internal init() {}

    private static let equalityArguments: [(AnyMathematicalExpression, AnyMathematicalExpression, Bool)] = [
        (.init(1), .init(Int64(1)), true),
        (.init(-1), .init(1), false),
        (.init(Pi()), .init(Pi()), true),
        (.init(Phi()), .init(Pi()), false),
        (.init(NaN()), .init(NaN()), true),
        (.init(Sum(1, 2)), .init(Sum(2, 1)), false),
        (.init(Difference(1, 2)), .init(Difference(1, 2)), true),
        (.init(Product(1, 2)), .init(Sum(1, 2)), false),
        (.init(Quotient(1, 2)), .init(Quotient(2, 4)), false),
        (.init(Power(1, 2)), .init(Power(1, 2)), true),
        (.init(Sum(Sum(1, 2), 3)), .init(Sum(Sum(1, 2), 3)), true),
        (.init(Sum(1, Sum(3, 4))), .init(Sum(Sum(1, 3), 4)), false)
    ]

    @Test(
        "Equality succeeds",
        arguments: Self.equalityArguments
    )
    internal func equalitySucceeds(
        lhs: AnyMathematicalExpression,
        rhs: AnyMathematicalExpression,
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
        lhs: AnyMathematicalExpression,
        rhs: AnyMathematicalExpression,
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
        lhs: AnyMathematicalExpression,
        rhs: AnyMathematicalExpression,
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
        lhs: AnyMathematicalExpression,
        rhs: AnyMathematicalExpression,
        expected: Bool
    ) {
        let result: Bool = lhs.isUnequal(to: rhs)
        #expect(result == !expected)
    }
}

// MARK: - Any

extension AnyMathematicalExpressionEquatableTests {
    @Test("Repeated type erasure preserves structural equality")
    internal func repeatedTypeErasurePreservesEquality() {
        let value: AnyMathematicalExpression = .init(AnyMathematicalExpression(Sum(1, 2)))
        #expect(value == AnyMathematicalExpression(Sum(1, 2)))
        #expect(value != AnyMathematicalExpression(3))
    }
}

// MARK: - Wide Integers

extension AnyMathematicalExpressionEquatableTests {
    @Test("Equality preserves the sign and magnitude of wide integers")
    @available(iOS 18.0, macCatalyst 18.0, macOS 15.0, tvOS 18.0, visionOS 2.0, watchOS 11.0, *)
    internal func equalityPreservesWideIntegers() {
        let value: AnyMathematicalExpression = .init(UInt64.max)
        let wider: AnyMathematicalExpression = .init(UInt128(UInt64.max))
        let negative: AnyMathematicalExpression = .init(-Int128(UInt64.max))
        let maximum: AnyMathematicalExpression = .init(UInt128.max)
        #expect(value == wider)
        #expect(value != negative)
        #expect(value != maximum)
    }
}
