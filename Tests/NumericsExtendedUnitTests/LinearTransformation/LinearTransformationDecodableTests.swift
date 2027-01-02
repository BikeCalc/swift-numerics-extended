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

@Suite("LinearTransformation Decodable Tests")
internal struct LinearTransformationDecodableTests {
    internal init() {}

    @Test(
        "Decode from JSON succeeds",
        arguments: [
            (#"{"lin":{"coef":1}}"#, .init(coefficient: 1)),
            (#"{"lin":{"coef":-1}}"#, .init(coefficient: -1)),
            (#"{"lin":{"coef":2}}"#, .init(coefficient: 2)),
            (#"{"lin":{"coef":-2}}"#, .init(coefficient: -2))
        ] as Array<(String, LinearTransformation<Int>)>
    )
    internal func decodeFromJSONSucceeds(
        json: String,
        value: LinearTransformation<Int>
    ) throws {
        let data: Data = try #require(json.data(using: .utf8))
        let result: LinearTransformation<Int> = try JSONDecoder().decode(
            LinearTransformation<Int>.self,
            from: data
        )
        #expect(result == value)
    }

    @Test(
        "Decode from JSON throws",
        arguments: [
            #"{"lin":{}}"#,
            #"{"lin":{"coef":"1"}}"#,
            #"{"aff":{"coef":1,"cons":2}}"#,
            #"{"coef":1}"#,
            #"[1,2]"#,
            #"true"#
        ] as Array<String>
    )
    internal func decodeFromJSONThrows(json: String) throws {
        let data: Data = try #require(json.data(using: .utf8))
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                LinearTransformation<Int>.self,
                from: data
            )
        }
    }
}
#endif
