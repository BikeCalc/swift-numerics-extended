// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import NumericsExtendedTestSupport
import Testing

@testable import NumericsExtended

@Suite("IdentityTransformation Sendable Tests")
internal struct IdentityTransformationSendableTests {
    internal init() {}

    @Test("Transferring between tasks preserves the value")
    internal func transferPreservesValue() async {
        let value: IdentityTransformation = .init()
        let result: IdentityTransformation = await genericTransfer(value)
        #expect(result == value)
    }
}
