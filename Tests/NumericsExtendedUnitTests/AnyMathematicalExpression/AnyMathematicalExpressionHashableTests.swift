// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("AnyMathematicalExpression Hashable Tests")
internal struct AnyMathematicalExpressionHashableTests {
    internal init() {}

    @Test(
        "Equal stored values produce equal hashes",
        arguments: [
            (.init(1), .init(Int64(1))),
            (.init(-1), .init(Int64(-1))),
            (.init(Pi()), .init(Pi())),
            (.init(Phi()), .init(Phi())),
            (.init(NaN()), .init(NaN())),
            (.init(Sum(1, 2)), .init(Sum(1, 2))),
            (.init(Difference(1, 2)), .init(Difference(1, 2))),
            (.init(Product(1, 2)), .init(Product(1, 2))),
            (.init(Quotient(1, 2)), .init(Quotient(1, 2))),
            (.init(Power(1, 2)), .init(Power(1, 2))),
            (.init(Sum(Sum(1, 2), 3)), .init(Sum(Sum(1, 2), 3))),
            (.init(Sum(1, Sum(3, 4))), .init(Sum(1, Sum(3, 4))))
        ] as Array<(AnyMathematicalExpression, AnyMathematicalExpression)>
    )
    internal func equalStoredValuesProduceEqualHashes(
        lhs: AnyMathematicalExpression,
        rhs: AnyMathematicalExpression
    ) {
        #expect(lhs == rhs)
        #expect(lhs.hashValue == rhs.hashValue)
        #expect(Set([lhs, rhs]).count == 1)
    }

    @Test(
        "Equivalent representations remain distinct hash keys",
        arguments: [
            (.init(1), .init(Power(1, 2))),
            (.init(-1), .init(Difference(1, 2))),
            (.init(Pi()), .init(Product(1, Pi()))),
            (.init(Phi()), .init(Product(1, Phi()))),
            (.init(NaN()), .init(Product(1, NaN()))),
            (.init(Sum(1, 2)), .init(Sum(2, 1))),
            (.init(Difference(1, 2)), .init(Difference(2, 3))),
            (.init(Product(1, 2)), .init(Sum(1, 1))),
            (.init(Quotient(1, 2)), .init(Quotient(2, 4))),
            (.init(Power(1, 2)), .init(Power(1, 3))),
            (.init(Sum(Sum(1, 2), 3)), .init(Sum(1, Sum(2, 3)))),
            (.init(Sum(1, Sum(3, 4))), .init(Sum(Sum(1, 3), 4)))
        ] as Array<(AnyMathematicalExpression, AnyMathematicalExpression)>
    )
    internal func equivalentRepresentationsRemainDistinctHashKeys(
        lhs: AnyMathematicalExpression,
        rhs: AnyMathematicalExpression
    ) {
        #expect(lhs != rhs)
        #expect(Set([lhs, rhs]).count == 2)
    }
}

// MARK: - Any

extension AnyMathematicalExpressionHashableTests {
    @Test("Repeated type erasure preserves hash keys")
    internal func repeatedTypeErasurePreservesHashKeys() {
        let value: AnyMathematicalExpression = .init(AnyMathematicalExpression(Sum(1, 2)))
        #expect(value.hashValue == AnyMathematicalExpression(Sum(1, 2)).hashValue)
        #expect(Set([value, AnyMathematicalExpression(Sum(1, 2))]).count == 1)
    }
}
