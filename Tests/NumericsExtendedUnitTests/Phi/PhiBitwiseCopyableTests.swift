// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Phi BitwiseCopyable Tests")
internal struct PhiBitwiseCopyableTests {
    internal init() {}

    @Test("Bitwise copying preserves values")
    internal func bitwiseCopyPreservesValue() {
        let value: Phi = .init()
        let copy: Phi = withUnsafeBytes(of: value) { bytes in
            bytes.loadUnaligned(as: Phi.self)
        }
        #expect(copy == value)
    }
}
