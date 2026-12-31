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

@Suite("Product Encodable Tests")
internal struct ProductEncodableTests {
    internal init() {}

    @Test(
        "Encode to JSON succeeds",
        arguments: [
            (.init(1, 2), #"{"prod":{"muld":1,"mulr":2}}"#),
            (.init(-1, 2), #"{"prod":{"muld":-1,"mulr":2}}"#),
            (.init(1, -2), #"{"prod":{"muld":1,"mulr":-2}}"#),
            (.init(-1, -2), #"{"prod":{"muld":-1,"mulr":-2}}"#)
        ] as Array<(Product<Int, Int>, String)>
    )
    internal func encodeToJSONSucceeds(
        value: Product<Int, Int>,
        json: String
    ) throws {
        let encoder: JSONEncoder = .init()
        encoder.outputFormatting = .sortedKeys
        let result: Data = try encoder.encode(value)
        let expected: Data = try #require(json.data(using: .utf8))
        #expect(result == expected)
    }
}
#endif
