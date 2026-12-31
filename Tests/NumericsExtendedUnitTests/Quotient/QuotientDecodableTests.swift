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

@Suite("Quotient Decodable Tests")
internal struct QuotientDecodableTests {
    internal init() {}

    @Test(
        "Decode from JSON succeeds",
        arguments: [
            (#"{"quot":{"divd":1,"divr":2}}"#, .init(1, 2)),
            (#"{"quot":{"divd":-1,"divr":2}}"#, .init(-1, 2)),
            (#"{"quot":{"divd":1,"divr":-2}}"#, .init(1, -2)),
            (#"{"quot":{"divd":-1,"divr":-2}}"#, .init(-1, -2)),
            (#"{"quot":{"divd":1,"divr":2},"other":1}"#, .init(1, 2))
        ] as Array<(String, Quotient<Int, Int>)>
    )
    internal func decodeFromJSONSucceeds(
        json: String,
        value: Quotient<Int, Int>
    ) throws {
        let data: Data = try #require(json.data(using: .utf8))
        let result: Quotient<Int, Int> = try JSONDecoder().decode(
            Quotient<Int, Int>.self,
            from: data
        )
        #expect(result == value)
    }

    @Test(
        "Decode from JSON throws",
        arguments: [
            #"{"quot":{"divd":1}}"#,
            #"{"quot":{"divr":2}}"#,
            #"{"quot":{"divd":"1","divr":2}}"#,
            #"{"quot":{"divd":1,"divr":"2"}}"#,
            #"[1,2]"#,
            #"true"#
        ] as Array<String>
    )
    internal func decodeFromJSONThrows(json: String) throws {
        let data: Data = try #require(json.data(using: .utf8))
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                Quotient<Int, Int>.self,
                from: data
            )
        }
    }
}
#endif
