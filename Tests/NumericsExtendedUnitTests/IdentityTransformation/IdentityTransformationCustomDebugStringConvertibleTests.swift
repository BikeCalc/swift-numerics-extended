// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("IdentityTransformation CustomDebugStringConvertible Tests")
internal struct IdentityTransformationCustomDebugStringConvertibleTests {
    internal init() {}

    @Test("Debug description succeeds")
    internal func debugDescriptionSucceeds() {
        let value: IdentityTransformation = .init()
        let result: String = value.debugDescription
        #expect(result == "IdentityTransformation()")
    }
}
