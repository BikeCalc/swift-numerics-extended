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

@Suite("NaN Decodable Tests")
internal struct NaNDecodableTests {
    internal init() {}

    @Test("Decode from JSON succeeds")
    internal func decodeFromJSONSucceeds() throws {
        let json: String = #""nan""#
        let value: NaN = .init()
        let data: Data = try #require(json.data(using: .utf8))
        let result: NaN = try JSONDecoder().decode(
            NaN.self,
            from: data
        )
        #expect(result == value)
    }

    @Test(
        "Decode from JSON throws",
        arguments: [
            #""NaN""#,
            #""unknown""#,
            #"{"cons":"nan"}"#,
            #"null"#
        ]
    )
    internal func decodeFromJSONThrows(json: String) throws {
        let data: Data = try #require(json.data(using: .utf8))
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(NaN.self, from: data)
        }
    }
}
#endif
