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

@Suite("AnyMathematicalExpression Encodable Tests")
internal struct AnyMathematicalExpressionEncodableTests {
    internal init() {}

    @Test(
        "Encode to JSON succeeds",
        arguments: [
            (.init(1), "1"),
            (.init(-1), "-1"),
            (.init(Pi()), #""pi""#),
            (.init(Phi()), #""phi""#),
            (.init(NaN()), #""nan""#),
            (.init(Sum(1, 2)), #"{"sum":{"add":2,"aug":1}}"#),
            (.init(Difference(1, 2)), #"{"diff":{"min":1,"sub":2}}"#),
            (.init(Product(1, 2)), #"{"prod":{"muld":1,"mulr":2}}"#),
            (.init(Quotient(1, 2)), #"{"quot":{"divd":1,"divr":2}}"#),
            (.init(Power(1, 2)), #"{"pow":{"base":1,"exp":2}}"#),
            (.init(Sum(Sum(1, 2), 3)), #"{"sum":{"add":3,"aug":{"sum":{"add":2,"aug":1}}}}"#),
            (.init(Sum(1, Sum(3, 4))), #"{"sum":{"add":{"sum":{"add":4,"aug":3}},"aug":1}}"#)
        ] as Array<(AnyMathematicalExpression, String)>
    )
    internal func encodeToJSONSucceeds(
        value: AnyMathematicalExpression,
        json: String
    ) throws {
        let encoder: JSONEncoder = .init()
        encoder.outputFormatting = .sortedKeys
        let result: Data = try encoder.encode(value)
        let expected: Data = try #require(json.data(using: .utf8))
        #expect(result == expected)
    }
}

// MARK: - Wide Integers

extension AnyMathematicalExpressionEncodableTests {
    @Test("Encoding preserves wide integer operands and exponents")
    @available(iOS 18.0, macCatalyst 18.0, macOS 15.0, tvOS 18.0, visionOS 2.0, watchOS 11.0, *)
    internal func encodingPreservesWideIntegers() throws {
        let value: AnyMathematicalExpression = .init(Power(Int128.min, UInt128.max))
        let json: String = #"{"pow":{"base":\#(Int128.min),"exp":\#(UInt128.max)}}"#
        let encoder: JSONEncoder = .init()
        encoder.outputFormatting = .sortedKeys
        let result: Data = try encoder.encode(value)
        let expected: Data = try #require(json.data(using: .utf8))
        #expect(result == expected)
    }
}
#endif
