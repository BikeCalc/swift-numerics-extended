// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("IdentityTransformation Equatable Tests")
internal struct IdentityTransformationEquatableTests {
    internal init() {}

    @Test("Equality succeeds")
    internal func equalitySucceeds() {
        let lhs: IdentityTransformation = .init()
        let rhs: IdentityTransformation = .init()
        let result: Bool = lhs == rhs
        #expect(result == true)
    }

    @Test("Inequality succeeds")
    internal func inequalitySucceeds() {
        let lhs: IdentityTransformation = .init()
        let rhs: IdentityTransformation = .init()
        let result: Bool = lhs != rhs
        #expect(result == false)
    }

    @Test("Is equal succeeds")
    internal func isEqualSucceeds() {
        let lhs: IdentityTransformation = .init()
        let rhs: IdentityTransformation = .init()
        let result: Bool = lhs.isEqual(to: rhs)
        #expect(result == true)
    }

    @Test("Is unequal succeeds")
    internal func isUnequalSucceeds() {
        let lhs: IdentityTransformation = .init()
        let rhs: IdentityTransformation = .init()
        let result: Bool = lhs.isUnequal(to: rhs)
        #expect(result == false)
    }
}
