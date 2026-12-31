// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Phi Hashable Tests")
internal struct PhiHashableTests {
    internal init() {}

    @Test("Equal stored values produce equal hashes")
    internal func equalStoredValuesProduceEqualHashes() {
        let lhs: Phi = .init()
        let rhs: Phi = .init()
        #expect(lhs == rhs)
        #expect(lhs.hashValue == rhs.hashValue)
        #expect(Set([lhs, rhs]).count == 1)
    }
}
