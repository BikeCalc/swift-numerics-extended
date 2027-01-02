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

@Suite("LinearTransformation Encodable Tests")
internal struct LinearTransformationEncodableTests {
    internal init() {}

    @Test(
        "Encode to JSON succeeds",
        arguments: [
            (.init(coefficient: 1), #"{"lin":{"coef":1}}"#),
            (.init(coefficient: -1), #"{"lin":{"coef":-1}}"#),
            (.init(coefficient: 2), #"{"lin":{"coef":2}}"#),
            (.init(coefficient: -2), #"{"lin":{"coef":-2}}"#)
        ] as Array<(LinearTransformation<Int>, String)>
    )
    internal func encodeToJSONSucceeds(
        value: LinearTransformation<Int>,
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
