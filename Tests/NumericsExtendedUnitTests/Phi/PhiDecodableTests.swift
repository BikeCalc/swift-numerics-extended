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

@Suite("Phi Decodable Tests")
internal struct PhiDecodableTests {
    internal init() {}

    @Test("Decode from JSON succeeds")
    internal func decodeFromJSONSucceeds() throws {
        let json: String = #""phi""#
        let value: Phi = .init()
        let data: Data = try #require(json.data(using: .utf8))
        let result: Phi = try JSONDecoder().decode(
            Phi.self,
            from: data
        )
        #expect(result == value)
    }

    @Test(
        "Decode from JSON throws",
        arguments: [
            #""Phi""#,
            #""unknown""#,
            #"{"cons":"phi"}"#,
            #"null"#
        ]
    )
    internal func decodeFromJSONThrows(json: String) throws {
        let data: Data = try #require(json.data(using: .utf8))
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Phi.self, from: data)
        }
    }
}
#endif
