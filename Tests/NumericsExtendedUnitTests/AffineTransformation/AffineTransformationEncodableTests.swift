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

@Suite("AffineTransformation Encodable Tests")
internal struct AffineTransformationEncodableTests {
    internal init() {}

    @Test(
        "Encode to JSON succeeds",
        arguments: [
            (.init(coefficient: 1, constant: 2), #"{"aff":{"coef":1,"cons":2}}"#),
            (.init(coefficient: -1, constant: 2), #"{"aff":{"coef":-1,"cons":2}}"#),
            (.init(coefficient: 1, constant: -2), #"{"aff":{"coef":1,"cons":-2}}"#),
            (.init(coefficient: -1, constant: -2), #"{"aff":{"coef":-1,"cons":-2}}"#)
        ] as Array<(AffineTransformation<Int, Int>, String)>
    )
    internal func encodeToJSONSucceeds(
        value: AffineTransformation<Int, Int>,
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
