// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

#if canImport(Foundation)
import Foundation
import Testing

@testable import NumericsExtended

@Suite("IdentityTransformation Encodable Tests")
internal struct IdentityTransformationEncodableTests {
    internal init() {}

    @Test("Encode to JSON succeeds")
    internal func encodeToJSONSucceeds() throws {
        let value: IdentityTransformation = .init()
        let json: String = #""id""#
        let result: Data = try JSONEncoder().encode(value)
        let expected: Data = try #require(json.data(using: .utf8))
        #expect(result == expected)
    }
}
#endif
