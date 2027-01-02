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

@Suite("IdentityTransformation Decodable Tests")
internal struct IdentityTransformationDecodableTests {
    internal init() {}

    @Test("Decode from JSON succeeds")
    internal func decodeFromJSONSucceeds() throws {
        let json: String = #""id""#
        let value: IdentityTransformation = .init()
        let data: Data = try #require(json.data(using: .utf8))
        let result: IdentityTransformation = try JSONDecoder().decode(
            IdentityTransformation.self,
            from: data
        )
        #expect(result == value)
    }

    @Test(
        "Decode from JSON throws",
        arguments: [
            #""unknown""#,
            #"{}"#,
            #"{"id":{}}"#,
            #"{"aff":{"coef":2,"cons":3}}"#,
            #"null"#
        ]
    )
    internal func decodeFromJSONThrows(json: String) throws {
        let data: Data = try #require(json.data(using: .utf8))
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(IdentityTransformation.self, from: data)
        }
    }
}
#endif
