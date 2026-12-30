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

@Suite("Difference Decodable Tests")
internal struct DifferenceDecodableTests {
    internal init() {}

    @Test(
        "Decode from JSON succeeds",
        arguments: [
            (#"{"dif":{"min":1,"sub":2}}"#, .init(1, 2)),
            (#"{"dif":{"min":-1,"sub":2}}"#, .init(-1, 2)),
            (#"{"dif":{"min":1,"sub":-2}}"#, .init(1, -2)),
            (#"{"dif":{"min":-1,"sub":-2}}"#, .init(-1, -2)),
            (#"{"dif":{"min":1,"sub":2},"other":1}"#, .init(1, 2))
        ] as Array<(String, Difference<Int, Int>)>
    )
    internal func decodeFromJSONSucceeds(
        json: String,
        value: Difference<Int, Int>
    ) throws {
        let data: Data = try #require(json.data(using: .utf8))
        let result: Difference<Int, Int> = try JSONDecoder().decode(
            Difference<Int, Int>.self,
            from: data
        )
        #expect(result == value)
    }

    @Test(
        "Decode from JSON throws",
        arguments: [
            #"{"dif":{"min":1}}"#,
            #"{"dif":{"sub":2}}"#,
            #"{"dif":{"min":"1","sub":2}}"#,
            #"{"dif":{"min":1,"sub":"2"}}"#,
            #"[1,2]"#,
            #"true"#
        ] as Array<String>
    )
    internal func decodeFromJSONThrows(json: String) throws {
        let data: Data = try #require(json.data(using: .utf8))
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                Difference<Int, Int>.self,
                from: data
            )
        }
    }
}
#endif
